🧭 Estructura y uso del repositorio

Repositorio: https://github.com/Axemazon/SICAP

📁 Árbol de carpetas (resumen)
SICAP/
├─ sql/
│  ├─ sicap_schema.sql               # Esquema BD (tablas, vistas, SP, catálogos)
│  └─ consultas_operativas.sql       # Consultas de control/seguimiento
├─ data/
│  ├─ sicap_sample_data.sql          # Datos de prueba (enero–junio 2025)
│  └─ csv/                           # Equivalente en CSV (prestadores, facturas, glosas, docs, movimientos)
├─ power-automate/
│  └─ power_automate_flows_sicap.zip # Blueprints de 4 flujos
├─ powerbi/
│  ├─ SICAP_PowerBI_Starter_Kit.zip  # Power Query M, DAX, TMDL, tema
│  └─ SICAP_PBIP/                    # Proyecto PBIP con CSVs de ejemplo y relación
├─ docs/
│  ├─ README_OPERATIVO_SICAP.md      # Paso a paso de implementación
│  ├─ PASO_A_PASO_GITHUB.md          # Guía para manejo del repo
│  └─ Acta_Entrega_SICAP.md          # Plantilla de acta
└─ README.md                         # Descripción general del proyecto

✅ Prerrequisitos

SQL Server (on-prem o Azure SQL) con acceso desde Power BI/Power Automate.

Power Automate con conectores: SharePoint, SQL, Outlook.

Power BI Desktop (2023 o superior).

SharePoint Online (biblioteca documental para radicación/soportes).

⚙️ Puesta en marcha (10–15 min)
1) Base de datos

Abrir SSMS.

Ejecutar sql/sicap_schema.sql (crea esquema sicap, tablas, vistas, sp_cambiar_estado).

(Opcional) Cargar de prueba: data/sicap_sample_data.sql.

Verificación rápida:

SELECT COUNT(*) cuentas FROM sicap.fact_cuenta_medica;
SELECT TOP 5 * FROM sicap.v_cuenta_estado_actual;

2) Flujos (Power Automate)

Importar power-automate/power_automate_flows_sicap.zip.

Configurar conexiones:

SQL_SERVER_NAME, DATABASE_NAME

Sitio y biblioteca SharePoint (ej. SICAP/10_Recepción_Cuentas)

Outlook para notificaciones

Flujos incluidos:

A Recepción FEV (radicación → estado Recibida)

B Validación RIPS (glosa o En Auditoría)

C NO PBS (verificación MIPRES → Aceptada/Con Glosa)

D Presupuesto y Pago (CDP→RP→OB→OP/CE + correo a prestador)

Sustituye los placeholders en las acciones SQL/SharePoint por tus valores reales.

3) Reportería (Power BI)

Opción A – Starter Kit

Descomprimir powerbi/SICAP_PowerBI_Starter_Kit.zip.

Conectar consultas M a tu servidor/BD, pegar medidas DAX y aplicar el tema.

Opción B – PBIP con datos simulados

Abrir powerbi/SICAP_PBIP/SICAP.pbip en Power BI Desktop.

Refrescar (carga CSV locales incluidos).

Crear 3 visuales básicos:

Tarjeta → Valor Total

Matriz → Prestadores[Nombre] × SUM(Cuentas[Valor])

Barras → Cuentas[Estado] × SUM(Cuentas[Valor])

Guardar como .pbix o exportar .pbit.

Luego, apuntar las consultas a tu SQL (reemplazar CSV por tablas sicap.*).

🔐 Permisos y seguridad

SQL: mínimo privilegio (BI solo SELECT; flujos INSERT/UPDATE).

SharePoint: carpetas por rol (Recepción, Auditoría, Presupuesto).

Power BI: acceso de solo lectura para áreas operativas.

GitHub: repo privado; no subir credenciales ni datos reales.

🛠️ Operación diaria (resumen)

Recepción carga FEV/soportes en 10_Recepción_Cuentas.

Flujos actualizan estado (glosas, auditoría, aceptaciones).

Presupuesto/Contabilidad registra CDP→RP→OB→OP/CE.

Notificación a prestadores.

Seguimiento en tablero (envejecimiento, glosas, ejecución).

📦 Entregables clave en este repo

Esquema BD y consultas operativas.

Blueprints de flujos de proceso.

Modelo y tema de Power BI + proyecto PBIP con datos simulados.

Documentación operativa y acta de entrega.
