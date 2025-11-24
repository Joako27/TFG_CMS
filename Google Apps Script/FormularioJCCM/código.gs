// URL base del servidor Flask
const BASE_URL = 'https://nonosmotic-nontechnological-regenia.ngrok-free.dev';


function include(filename) {
  return HtmlService.createHtmlOutputFromFile(filename).getContent();
}

// Punto de entrada cuando despliegas como Web App
function doGet() {
  var template = HtmlService.createTemplateFromFile('formulario');
  return template.evaluate()
    .setTitle('Formulario de Registro')
    .setXFrameOptionsMode(HtmlService.XFrameOptionsMode.ALLOWALL);
}
// Función auxiliar para peticiones POST con JSON
function postJSON(endpoint, data) {
  try {
    const response = UrlFetchApp.fetch(`${BASE_URL}${endpoint}`, {
      method: 'post',
      contentType: 'application/json',
      payload: JSON.stringify(data)
    });
    return JSON.parse(response.getContentText());
  } catch (err) {
    console.error(`Error en POST ${endpoint}:`, err);
    return { error: true, mensaje: `Error al llamar a ${endpoint}` };
  }
}

// Función auxiliar para peticiones GET
function getJSON(endpoint) {
  try {
    const response = UrlFetchApp.fetch(`${BASE_URL}${endpoint}`);
    return JSON.parse(response.getContentText());
  } catch (err) {
    console.error(`Error en GET ${endpoint}:`, err);
    return { error: true, mensaje: `Error al llamar a ${endpoint}` };
  }
}

// Llamadas al servidor Flask con manejo de errores
function obtenerComunidades() {
  console.log("Obteniendo comunidades");
  const data = getJSON('/comunidades');
  return data.comunidades || [];
}

function obtenerMunicipios(comunidad) {
  if (!comunidad) return [];
  const data = postJSON('/municipios', { comunidad });
  return data.municipios || [];
}

function obtenerLocalidades(municipio) {
  if (!municipio) return [];
  const data = postJSON('/localidades', { municipio });
  return data.localidades || [];
}

function obtenerEmpresas(tipo) {
  if (!tipo) return [];
  const data = postJSON('/empresas', { tipo });
  return data.empresas || [];
}

function enviarFormulario(datos) {
  // Validación básica antes de enviar
  if (!datos.tipoUsuario || !datos.comunidad || !datos.municipio || !datos.localidad) {
    return { ok: false, mensaje: "Faltan campos obligatorios" };
  }

  const data = postJSON('/json', datos);
  if (data.error) {
    return { ok: false, mensaje: "Error al enviar formulario" };
  }
  return { ok: true, mensaje: data };
}


