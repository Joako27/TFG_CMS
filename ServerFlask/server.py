import os
from flask import Flask, request, jsonify
import mysql.connector
from decorators import make_db_endpoint

# Configuración de la base de datos
db_config = {
    'host': 'localhost',
    'user': 'root',
    'password': 'root',
    'database': 'cm_cuest'
}

app = Flask(__name__)
db_endpoint = make_db_endpoint(app, db_config)

# Endpoint para verificar contraseña y devolver nombre de empresa
@app.route('/password', methods=['POST'])
@db_endpoint
def verificar_contraseña(cursor, request):
    data = request.get_json()
    if not data or 'password' not in data:
        return jsonify({"error": "Falta el campo 'password'"}), 400

    contraseña_ingresada = data['password']
    query = """
        SELECT Empresa.Nombre
        FROM Contraseñas
        JOIN Empresa ON Contraseñas.ID_Empresa = Empresa.ID_Empresa
        WHERE Contraseñas.contraseña = %s
    """
    cursor.execute(query, (contraseña_ingresada,))
    resultado = cursor.fetchone()

    if resultado:
        nombre_empresa = resultado[0]
        return jsonify({"acceso": "concedido", "empresa": nombre_empresa}), 200
    else:
        return jsonify({"acceso": "denegado"}), 401


# Otro endpoint para recibir JSON (no necesita DB)
@app.route('/json', methods=['POST'])
def recibir_json():
    data = request.get_json()
    if not data:
        return jsonify({"error": "No se recibió un JSON válido"}), 400
    return jsonify({"mensaje": "JSON recibido correctamente", "contenido": data}), 200


# GET: Comunidades
@app.route('/comunidades', methods=['GET'])
@db_endpoint
def obtener_comunidades(cursor, request):
    cursor.execute("SELECT DISTINCT Comunidad FROM Ubicacion")
    comunidades = [fila[0] for fila in cursor.fetchall()]
    return jsonify({"comunidades": comunidades})


# POST: Municipios de una comunidad
@app.route('/municipios', methods=['POST'])
@db_endpoint
def obtener_municipios(cursor, request):
    data = request.get_json()
    comunidad = data.get('comunidad')
    if not comunidad:
        return jsonify({"error": "Falta el campo 'comunidad'"}), 400

    cursor.execute("SELECT DISTINCT Municipio FROM Ubicacion WHERE Comunidad = %s", (comunidad,))
    municipios = [fila[0] for fila in cursor.fetchall()]
    return jsonify({"municipios": municipios})


# POST: Localidades de un municipio
@app.route('/localidades', methods=['POST'])
@db_endpoint
def obtener_localidades(cursor, request):
    data = request.get_json()
    municipio = data.get('municipio')
    if not municipio:
        return jsonify({"error": "Falta el campo 'municipio'"}), 400

    cursor.execute("SELECT DISTINCT Localidad FROM Ubicacion WHERE Municipio = %s", (municipio,))
    localidades = [fila[0] for fila in cursor.fetchall()]
    return jsonify({"localidades": localidades})


# POST: Lista de empresas por tipo
@app.route('/empresas', methods=['POST'])
@db_endpoint
def obtener_empresas_por_tipo(cursor, request):
    data = request.get_json()
    tipo = data.get('tipo')
    if tipo not in ['Publica', 'Privada']:
        return jsonify({"error": "El campo 'tipo' debe ser 'Publica' o 'Privada'"}), 400

    cursor.execute("SELECT Nombre FROM Empresa WHERE TipoEmpresa = %s", (tipo,))
    empresas = [fila[0] for fila in cursor.fetchall()]
    return jsonify({"tipo": tipo, "empresas": empresas})

if __name__ == '__main__':
    port = int(os.environ.get("PORT", 5000))
    app.run(host='0.0.0.0', port=port)

