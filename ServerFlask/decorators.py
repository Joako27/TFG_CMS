from functools import wraps
import mysql.connector
from flask import jsonify, request

def make_db_endpoint(app, db_config):
    def db_endpoint(query_function):
        @wraps(query_function)
        def wrapper(*args, **kwargs):
            conn = None
            cursor = None
            try:
                conn = mysql.connector.connect(**db_config)
                cursor = conn.cursor()
                result = query_function(cursor, request, *args, **kwargs)
                return result
            except mysql.connector.Error as err:
                app.logger.error(f"Error en {request.path}: {err}")
                return jsonify({"error": "Error interno en el servidor"}), 500
            finally:
                if cursor is not None:
                    cursor.close()
                if conn is not None:
                    conn.close()
        return wrapper
    return db_endpoint