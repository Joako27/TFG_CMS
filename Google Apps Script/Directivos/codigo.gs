/****************************
 * CONFIG
 ****************************/
const SHEET_PASSWORDS   = "contraseñas";          // Hoja con contraseñas válidas (columna A, desde A2)
const SHEET_EMPRESAS    = "Empresas";             // A: Privadas, C: Públicas
const SHEET_UBICACION   = "Ubicacion";            // A: Comunidad, B: Municipio/Provincia, C: Localidad
const SHEET_RESPUESTAS  = "RespuestasAltaDireccion";
const FLASK_WEBHOOK_URL = "https://99af-161-67-106-37.ngrok-free.app/webhook"; // cambia si procede
const SPREADSHEET_ID = '1ocdScqFXnK-G3oa8a_XkNdh19JwBOI1gWrBbEf7H9Zc';

/****************************
 * MAPA DE IDs DE PREGUNTAS
 * (valorRespuesta es numérico)
 ****************************/
const QUESTION_ID_MAP = {
  // Preguntas iniciales (gates)
  q_iso27001: 1, q_formaciones: 2, q_proveedores: 3, q_auditorias: 4, q_bcp: 5, q_drp: 6, q_ejercicios: 7,
  // Gobernanza
  gov_medida_cumplimiento: 8,  gov_aplica_norma: 9,  gov_gdpr: 10, gov_revision_periodica: 11, gov_depto: 12, gov_politicas: 13,
  // Concienciación
  conc_efectividad: 14, conc_frecuencia: 15, conc_actualizacion: 16, conc_formacion_adecuada: 17, conc_metricas: 18, conc_cultura: 19,
  // Terceros
  terc_clausulas: 20, terc_revisiones: 21, terc_evalua: 22, terc_certificaciones: 23, terc_monitoriza: 24, terc_auditoria: 25,
  // Auditoría y Monitoreo
  aud_info_util: 26, aud_frecuencia: 27, aud_estandares: 28, aud_siem: 29, aud_pdca: 30, aud_revision_ejecutiva: 31,
  // Continuidad
  con_bcp_cobertura: 32, con_actualiza_bcp: 33, con_politicas: 34, con_pruebas_rest: 35, con_simulacros_direccion: 36,
  // Preparación y Defensa
  prep_personal: 37, prep_velocidad: 38, prep_empresa: 39, prep_irt: 40, prep_info_junta: 41,
  // Pruebas y Ejercicios
  pru_efectividad: 42, pru_frecuencia_ejercicios: 43, pru_pentest: 44, pru_phishing: 45, pru_vuln: 46, pru_seguimiento: 47,
  // Opinión
  op_compromiso: 48, op_estrategia: 49, op_impacto_decisiones: 50, op_confidencial: 51, op_inversion: 52
};

/****************************
 * API AUXILIAR PARA HTML (seguro)
 ****************************/

function getSS() {
  return SpreadsheetApp.openById(SPREADSHEET_ID);
}

function checkPassword(pwd) {
  const ss = getSS();
  const sh = ss.getSheetByName('Contraseñas');
  if (!sh) return false;
  const list = sh.getRange('A2:A').getValues().flat().filter(String);
  return list.includes(pwd);
}

/****************************
 * WEB APP
 ****************************/
function doGet() {
  const ss = getSS();

  // Empresas
  const shEmp = ss.getSheetByName(SHEET_EMPRESAS);
  const empresasPrivadas = shEmp ? shEmp.getRange("A2:A").getValues().flat().filter(String) : [];
  const empresasPublicas = shEmp ? shEmp.getRange("C2:C").getValues().flat().filter(String) : [];

  // Ubicación
  const shUbi = ss.getSheetByName(SHEET_UBICACION);
  let estructuraUbicacion = {};
  if (shUbi) {
    const last = shUbi.getLastRow();
    if (last > 1) {
      const raw = shUbi.getRange(2, 1, last - 1, 3).getValues();
      raw.forEach(([com, muni, loc]) => {
        if (!com || !muni || !loc) return;
        if (!estructuraUbicacion[com]) estructuraUbicacion[com] = {};
        if (!estructuraUbicacion[com][muni]) estructuraUbicacion[com][muni] = [];
        estructuraUbicacion[com][muni].push(loc);
      });
    }
  }

  const datos = {
    privadas: empresasPrivadas,
    publicas: empresasPublicas,
    ubicacionEstructurada: estructuraUbicacion
  };

  const html = `
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8" />
<title>Cuestionario – Alta Dirección</title>
<meta name="viewport" content="width=device-width, initial-scale=1" />
<style>
  :root { --fg:#1f2937; --muted:#6b7280; --bg:#f5f7fb; --card:#fff; --brand:#2563eb; --red:#ef4444; }
  * { box-sizing: border-box; }
  body { font-family: Inter, system-ui, Arial, sans-serif; background: var(--bg); color: var(--fg); padding: 24px; }
  .wrapper { max-width: 1000px; margin: 0 auto; }
  h1 { margin: 0 0 16px; text-align: center; }
  .card { background:#fff; border-radius: 12px; box-shadow: 0 6px 16px rgba(0,0,0,.08); padding: 20px; margin-bottom: 16px; }
  fieldset { border:1px solid #e5e7eb; border-radius: 10px; padding:16px; margin:0 0 16px; }
  legend { padding:0 8px; font-weight:600; color: var(--muted); }
  label { display:block; margin: 10px 0 6px; font-weight:600; }
  .row { display:grid; grid-template-columns: 1fr 1fr; gap: 12px; }
  .row-3 { grid-template-columns: repeat(3, 1fr); }
  select, input[type="text"], input[type="number"], input[type="password"] { width:100%; padding:10px; border:1px solid #d1d5db; border-radius:8px; }
  .radio-inline { display:inline-flex; align-items:center; gap:6px; margin-right:14px; }
  .muted { color: var(--muted); font-size: 12px; }
  .hidden { display:none !important; }
  .dep { transition: opacity .2s ease; }
  .badge { display:inline-block; background:#eef2ff; color:#3730a3; border:1px solid #c7d2fe; font-size:12px; padding:2px 8px; border-radius:999px; margin-left:8px; }
  .submit { display:block; width:100%; background: var(--brand); color:#fff; border:0; padding:14px 16px; border-radius:10px; font-weight:700; cursor:pointer; margin-top: 12px; }
  .submit:hover { filter:brightness(.95); }
  .ok { text-align:center; margin-top:12px; font-weight:600; }
  .error { color: var(--red); margin-top: 8px; font-size: 14px; }
  .req { color:#ef4444; margin-left:4px; }
  @media (max-width: 820px) { .row, .row-3 { grid-template-columns: 1fr; } }
</style>
<script>
  const datos = ${JSON.stringify(datos)};

  // ------- helpers inputs -------
  function radiosVal(name){
    const el = document.querySelector('input[name="'+name+'"]:checked');
    return el ? el.value : null;
  }
  function setWithin(el, {required=null, disabled=null, clear=false}={}){
    if(!el) return;
    const inputs = el.querySelectorAll('select, input, textarea');
    inputs.forEach(i=>{
      if(clear){
        if(i.type==='radio' || i.type==='checkbox'){ i.checked = false; }
        else i.value = '';
      }
      if(required!==null){
        if(required) i.setAttribute('required','true'); else i.removeAttribute('required');
      }
      if(disabled!==null){
        if(disabled) i.setAttribute('disabled','true'); else i.removeAttribute('disabled');
      }
    });
  }

  // ------- dependencias (!) -------
  const DEP_MAP = {
    q_iso27001: ['gov'],
    q_formaciones: ['conc'],
    q_proveedores: ['terc'],
    q_auditorias: ['aud'],
    q_bcp: ['bcp'],
    q_drp: ['drp'],
    q_ejercicios: ['pru']
  };
  function updateDependencies(){
    for(const gate in DEP_MAP){
      const val = radiosVal(gate); // 1 (Sí) | 0 (No)
      const cats = DEP_MAP[gate];
      cats.forEach(cat=>{
        document.querySelectorAll('.dep-' + cat).forEach(el=>{
          const hide = (val === '0');
          el.classList.toggle('hidden', hide);
          setWithin(el, {required: !hide, disabled: hide, clear: hide});
        });
      });
    }
  }

  // ------- helpers de UI (inputs) -------
  function siNo(name, lbl){
    return \`
      <label>\${lbl} <span class="req">*</span></label>
      <div>
        <label class="radio-inline"><input type="radio" name="\${name}" value="1" required> Sí</label>
        <label class="radio-inline"><input type="radio" name="\${name}" value="0"> No</label>
      </div>\`;
  }
  function likert(name, lbl){
    return \`
      <label>\${lbl} <span class="req">*</span></label>
      <div>
        <label class="radio-inline"><input type="radio" name="\${name}" value="1" required> 1 (Muy baja)</label>
        <label class="radio-inline"><input type="radio" name="\${name}" value="2"> 2</label>
        <label class="radio-inline"><input type="radio" name="\${name}" value="3"> 3</label>
        <label class="radio-inline"><input type="radio" name="\${name}" value="4"> 4</label>
        <label class="radio-inline"><input type="radio" name="\${name}" value="5"> 5 (Muy alta)</label>
      </div>\`;
  }
  function selectNum(name, lbl, opts){ // opts: array de strings, valores 1..N
    const options = opts.map((t,i)=>\`<option value="\${i+1}">\${t}</option>\`).join('');
    return \`
      <label>\${lbl} <span class="req">*</span></label>
      <select name="\${name}" required>
        <option value="" selected disabled>Selecciona...</option>
        \${options}
      </select>\`;
  }

  // ------- Password gate -------
  function validarAcceso() {
    const pwd = document.getElementById('accessPassword').value || "";
    const msg = document.getElementById('accessMsg');
    msg.textContent = '';

    google.script.run.withSuccessHandler(ok => {
      if (ok) {
        const accessCard = document.getElementById('accessCard');
        const formCard = document.getElementById('formCard');
        if (accessCard && formCard) {
          accessCard.classList.add('hidden');
          formCard.classList.remove('hidden');
          window.scrollTo({ top: 0, behavior: 'smooth' });
        } else {
          msg.textContent = 'Error interno: elementos no encontrados.';
        }
      } else {
        msg.textContent = 'Contraseña incorrecta.';
      }
    }).checkPassword(pwd);
  }

  // ------- inicio -------
  window.addEventListener('DOMContentLoaded', ()=>{
    document.getElementById('accessBtn').addEventListener('click', validarAcceso);

    // gates
    Object.keys(${JSON.stringify(Object.keys(QUESTION_ID_MAP)
      .filter(k=>k.startsWith('q_')))
    }).forEach(()=>{}); // no-op, quirksafe
    ['q_iso27001','q_formaciones','q_proveedores','q_auditorias','q_bcp','q_drp','q_ejercicios']
      .forEach(n=>{
        document.querySelectorAll('input[name="'+n+'"]').forEach(r=>r.addEventListener('change', updateDependencies));
      });

    const preguntasIniciales = [
      ['q_iso27001','¿La empresa está certificada con ISO 27001 u otros estándares similares? (Gobernanza)'],
      ['q_formaciones','¿Se imparten formaciones en ciberseguridad? (Concienciación)'],
      ['q_proveedores','¿La empresa tiene proveedores externos o terceros? (Terceros)'],
      ['q_auditorias','¿La empresa realiza auditorías de seguridad? (Auditoría y Monitoreo)'],
      ['q_bcp','¿La empresa cuenta con Plan de Continuidad del Negocio (BCP)? (Continuidad)'],
      ['q_drp','¿La empresa cuenta con Plan de Recuperación ante Desastres (DRP)? (Continuidad)'],
      ['q_ejercicios','¿Se realizan ejercicios de ciberseguridad? (Pruebas)']
    ];
    const contenedor = document.getElementById('preguntasIniciales');
    contenedor.innerHTML = preguntasIniciales.map(([name, label]) => siNo(name, label)).join('');

    function renderCuestionario() {
      const bloques = {
        bloqueGobernanza: [
          likert('gov_medida_cumplimiento','¿En qué medida la empresa sigue normativas/leyes de ciberseguridad?'),
          siNo('gov_aplica_norma','(!) La empresa aplica activamente controles/principios de la(s) norma(s).'),
          siNo('gov_gdpr','La empresa cumple con GDPR en recogida/tratamiento de datos personales.'),
          siNo('gov_revision_periodica','(!) Revisión periódica documentada de cumplimiento (GDPR/ISO/otros).'),
          siNo('gov_depto','Departamento de Ciberseguridad operativo con roles definidos.'),
          siNo('gov_politicas','Políticas aprobadas por la alta dirección y comunicadas regularmente.')
        ],
        bloqueConcienciacion: [
          likert('conc_efectividad','(!) ¿Qué tan efectiva es la formación en ciberseguridad?'),
          selectNum('conc_frecuencia','(!) ¿Con qué frecuencia se imparten formaciones?',['Anualmente','Cada 2 años','Sólo tras cambios normativos/incidentes']),
          selectNum('conc_actualizacion','(!) ¿Con qué frecuencia se actualizan los contenidos?',['Cada 6 meses','Anualmente','Solo tras un incidente','No se actualizan']),
          likert('conc_formacion_adecuada','(!) Los empleados reciben formación adecuada en ciberseguridad.'),
          selectNum('conc_metricas','(!) ¿Se miden métricas de asistencia/desempeño?',['Sí, tras cada curso','Sí, anualmente','No se miden']),
          likert('conc_cultura','La dirección fomenta una cultura de ciberseguridad.')
        ],
        bloqueTerceros: [
          likert('terc_clausulas','(!) ¿Qué tan adecuadas son las cláusulas de seguridad en contratos?'),
          selectNum('terc_revisiones','(!) ¿Con qué frecuencia se revisan evaluaciones de proveedores críticos?',['Cada 6 meses','Anualmente','Cada 2 años','No se revisan']),
          likert('terc_evalua','(!) Se evalúa correctamente a proveedores antes de su contratación.'),
          siNo('terc_certificaciones','(!) Se exigen certificaciones (p.ej. ISO 27001) a proveedores críticos.'),
          likert('terc_monitoriza','(!) Se monitoriza el cumplimiento de controles contractuales.'),
          siNo('terc_auditoria','(!) Auditoría independiente de seguridad a proveedores críticos.')
        ],
        bloqueAuditoria: [
          likert('aud_info_util','(!) ¿Qué tan útiles son los informes de auditoría para la dirección?'),
          selectNum('aud_frecuencia','(!) ¿Con qué frecuencia se realizan auditorías?',['Trimestralmente','Anualmente','Cada 2-3 años']),
          siNo('aud_estandares','(!) Auditorías basadas en estándares de ciberseguridad.'),
          siNo('aud_siem','(!) Uso de SIEM para recolección/correlación de eventos.'),
          siNo('aud_pdca','(!) Resultados integrados en mejora continua (PDCA).'),
          siNo('aud_revision_ejecutiva','Incidentes de SIEM se revisan en reuniones ejecutivas.')
        ],
        bloqueContinuidad: [
          likert('con_bcp_cobertura','(!) ¿En qué medida el BCP cubre procesos críticos?'),
          selectNum('con_actualiza_bcp','(!) ¿Se actualiza el BCP tras cambios significativos?',['Tras cada cambio','Anualmente','Nunca']),
          selectNum('con_politicas','¿Con qué frecuencia se revisan/actualizan políticas de seguridad?',['Anualmente','Cada 3 años','No se imparten']),
          selectNum('con_pruebas_rest','(!) ¿Se hacen pruebas de restauración de datos (DRP)?',['Anualmente','Semestralmente','Nunca']),
          siNo('con_simulacros_direccion','La alta dirección participa en simulacros de crisis.')
        ],
        bloquePreparacion: [
          likert('prep_personal','¿Qué tan preparado/a se siente para actuar ante un incidente?'),
          likert('prep_velocidad','¿La velocidad de respuesta mitiga el impacto adecuadamente?'),
          likert('prep_empresa','La empresa está preparada para defenderse de un ciberataque.'),
          siNo('prep_irt','La empresa cuenta con un equipo IRT formal.'),
          selectNum('prep_info_junta','¿Tiempo para informar a la junta de incidentes críticos?',['Inmediatamente','Menos de 24 h','Más de 24 h'])
        ],
        bloquePruebas: [
          likert('pru_efectividad','¿Qué tan efectivos son los ejercicios de ciberseguridad?'),
          selectNum('pru_frecuencia_ejercicios','¿Con qué frecuencia se realizan ciber-ejercicios?',['Anualmente','Cada 3 años','Cada muchos años']),
          selectNum('pru_pentest','(!) ¿Frecuencia de pentests a apps críticas?',['Trimestralmente','Semestralmente','Anualmente','No se realizan']),
          selectNum('pru_phishing','(!) ¿Frecuencia de simulaciones de phishing?',['Trimestralmente','Semestralmente','Anualmente','No se realizan']),
          siNo('pru_vuln','(!) Resultados se incorporan al plan de gestión de vulnerabilidades.'),
          siNo('pru_seguimiento','(!) Se evalúa cumplimiento de hallazgos y se reporta a dirección.')
        ],
        bloqueOpinion: [
          likert('op_compromiso','¿Nivel de compromiso personal con la ciberseguridad?'),
          likert('op_estrategia','¿La ciberseguridad está integrada en la estrategia general?'),
          likert('op_impacto_decisiones','¿Sus decisiones impactan la postura de ciberseguridad?'),
          likert('op_confidencial','¿Qué tan seguro/a se siente con el manejo de información confidencial?'),
          likert('op_inversion','¿Participación en decisiones de inversión en ciberseguridad?')
        ]
      };

      Object.entries(bloques).forEach(([id, preguntas]) => {
        const cont = document.getElementById(id);
        if (cont) cont.innerHTML = preguntas.join('');
      });
    }
    renderCuestionario();
    updateDependencies();


    // envío
    const form = document.getElementById('form');
    form.addEventListener('submit', async (e)=>{
      e.preventDefault();
      const fd = new FormData(form);
      const res = await fetch(location.origin + location.pathname, { method:'POST', body: fd });
      const txt = await res.text();
      document.getElementById('respuesta').innerHTML = '<p class="ok">'+ txt +'</p>';
      window.scrollTo({top:0, behavior:'smooth'});
    });
  });
</script>
</head>
<body>
<div class="wrapper">
  <h1>Cuestionario para Alta Dirección <span class="badge">Ciberseguridad</span></h1>

  <!-- Tarjeta de acceso por contraseña -->
  <div id="accessCard" class="card">
    <label>Introduce la contraseña para acceder <span class="req">*</span></label>
    <input type="password" id="accessPassword" placeholder="••••••••" autocomplete="current-password" />
    <button id="accessBtn" class="submit" type="button">Acceder</button>
    <div id="accessMsg" class="error"></div>
    <p class="muted">La contraseña se valida contra la hoja “${SHEET_PASSWORDS}”.</p>
  </div>

  <!-- Formulario principal -->
  <form id="formCard" class="card hidden">
    <div id="form">

      <!-- Datos de nombre de equipo y nº de personas -->
      <fieldset>
        
      </fieldset>

      <!-- Preguntas iniciales (gates) -->
      <fieldset>
        <legend>Preguntas iniciales (control de secciones)</legend>
        <div id="preguntasIniciales"></div>
        <p class="muted">Los ítems marcados como (!) se ocultarán si aquí respondes "No" en su categoría.</p>
      </fieldset>

      <fieldset>
      <legend>Gobernanza / Gestión de Seguridad</legend>
      <div id="bloqueGobernanza" class="dep dep-gov"></div>
      </fieldset>

      <fieldset>
        <legend>Concienciación y Formación</legend>
        <div id="bloqueConcienciacion" class="dep dep-conc"></div>
      </fieldset>

      <fieldset>
      <legend>Gestión de terceros / Proveedores</legend>
      <div id="bloqueTerceros" class="dep dep-terc"></div>
      </fieldset>

      <fieldset>
      <legend>Auditoría y Monitoreo</legend>
      <div id="bloqueAuditoria" class="dep dep-aud"></div>
      </fieldset>

      <fieldset>
      <legend>Continuidad del negocio y Resiliencia</legend>
      <div id="bloqueContinuidad" class="dep dep-bcp"></div>
      </fieldset>

      <fieldset>
      <legend>Preparación y Defensa</legend>
      <div id="bloquePreparacion" class="dep dep-drp"></div>
      </fieldset>

      <fieldset>
      <legend>Pruebas y Ejercicios de Ciberseguridad</legend>
      <div id="bloquePruebas" class="dep dep-pru"></div>
      </fieldset>

      <fieldset>
      <legend>Opinión (Cultura, Percepción y Compromiso)</legend>
      <div id="bloqueOpinion" class="dep"></div>
      </fieldset>

      <button class="submit" type="submit">Enviar respuestas</button>
      <div id="respuesta"></div>
    </div>
  </form>
</div>
</body>
</html>
  `;
  return HtmlService.createHtmlOutput(html).setXFrameOptionsMode(HtmlService.XFrameOptionsMode.ALLOWALL);
}

function doPost(e) {
  const ss = SpreadsheetApp.getActiveSpreadsheet();
  const sheet = ss.getSheetByName(SHEET_RESPUESTAS) || ss.insertSheet(SHEET_RESPUESTAS);

  // Cabecera simple si no existe
  if (sheet.getLastRow() === 0) {
    sheet.appendRow(["id","fecha","payload_json"]);
  }

  // ID incremental (contando filas reales)
  const data = sheet.getDataRange().getValues();
  const numReal = data.filter(r => r.some(c => c !== "")).length;
  const id = numReal > 1 ? numReal : 1;

  const tz = Session.getScriptTimeZone();
  const fecha = Utilities.formatDate(new Date(), tz, "dd/MM/yyyy"); // <-- formato solicitado

  // --------- Campos de clasificación para JSON ----------
  const esEmpresa = (e.parameter.tipo === "1") ? 1 : 0;
  const tipoEmpresa = e.parameter.tipoEmpresa || ""; // "Privada"|"Pública" (sólo si esEmpresa=1)
  const esPrivada = (esEmpresa && tipoEmpresa === "Privada") ? "1" : "0";
  const nombreEmpresa = (esEmpresa ? (e.parameter.nombreEmpresa || "N/A") : "N/A");

  const comunidad = e.parameter.comunidad || "";
  const municipio = e.parameter.municipio || "";
  const localidad = e.parameter.localidad || "";
  const codigoPostal = e.parameter.codigoPostal ? parseInt(e.parameter.codigoPostal, 10) : null;

  const rol = e.parameter.rol || "Directivo"; // por defecto
  const sexo = e.parameter.sexo ? parseInt(e.parameter.sexo, 10) : null; // 1/2/3
  const edad = e.parameter.edad ? parseInt(e.parameter.edad, 10) : null;

  // --------- Construir array "cuestionario" ----------
  const cuestionario = [];
  Object.keys(QUESTION_ID_MAP).forEach(k => {
    if (k in e.parameter && e.parameter[k] !== "") {
      const val = parseInt(e.parameter[k], 10);
      if (!isNaN(val)) {
        cuestionario.push({ idPregunta: QUESTION_ID_MAP[k], valorRespuesta: val });
      }
    }
  });

  // --------- Payload JSON EXACTO ----------
  const payload = {
    fecha: fecha,
    esEmpresa: esEmpresa,
    nombreEmpresa: nombreEmpresa,
    esPrivada: esPrivada,                 // "1" privada, "0" pública/no empresa
    comunidad: comunidad,
    municipio: municipio,
    localidad: localidad,
    codigoPostal: codigoPostal,
    rol: rol,
    sexo: sexo,
    edad: edad,
    tipoCuestionario: "Directivo",
    cuestionario: cuestionario
  };

  // Guardar fila (JSON stringificado)
  sheet.appendRow([id, fecha, JSON.stringify(payload)]);

  // Enviar a Flask
  if (FLASK_WEBHOOK_URL && FLASK_WEBHOOK_URL.trim() !== "") {
    const options = {
      method: 'post',
      contentType: 'application/json',
      payload: JSON.stringify(payload),
      muteHttpExceptions: true
    };
    try {
      const resp = UrlFetchApp.fetch(FLASK_WEBHOOK_URL, options);
      Logger.log('Flask respondió ' + resp.getResponseCode() + ': ' + resp.getContentText());
    } catch (err) {
      Logger.log('Error al enviar POST: ' + err);
    }
  }

  return ContentService.createTextOutput("Respuestas registradas correctamente.");
}
