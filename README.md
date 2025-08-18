SICAP – Sistema de Información para Cuentas en Salud (Prototipo)
📌 Descripción General

El SICAP es un prototipo de sistema para la Secretaría de Salud del Cauca, diseñado con el fin de mejorar la trazabilidad de las cuentas médicas y su proceso de auditoría, aval, programación presupuestal y pago.

Este entregable incluye la estructura de base de datos, consultas operativas, un kit de Power BI para visualización y ejemplos de integración con Power Automate, permitiendo implementar flujos semiautomatizados de recepción, control y reporte.

📂 Estructura del Proyecto
SICAP_Entrega_Completa/
│
├── sql/
│   ├── sicap_schema.sql              # Esquema completo: tablas, vistas, SP, catálogos
│   └── consultas_operativas.sql      # Consultas listas para gestión y reportes
│
├── data/
│   ├── sicap_sample_data.sql         # Datos de prueba (enero–junio 2025)
│   └── csv/                          # Datos en formato CSV para pruebas y carga inicial
│
├── power-automate/
│   ├── power_automate_flows_sicap.zip # Flujos de ejemplo listos para importar
│   └── README_FLOWS.md                # Guía de uso en Power Automate
│
├── powerbi/
│   ├── SICAP_PowerBI_Starter_Kit.zip  # Consultas M, medidas DAX y tema de visualización
│   └── SICAP_PBIP/                    # Proyecto Power BI (PBIP) con datos simulados
│
├── docs/
│   ├── README_OPERATIVO_SICAP.md      # Este documento
│   ├── PASO_A_PASO_GITHUB.md          # Guía para cargar a GitHub
│   └── Acta_Entrega_SICAP.md          # Acta de entrega lista para diligenciar
│
└── repo/
    └── sicap-repo.zip                 # Carpeta empaquetada lista para subir a GitHub

⚙️ Instalación y Uso
1. Base de Datos (SQL Server)

Crear una base de datos SICAP.

Ejecutar sql/sicap_schema.sql → crea tablas, vistas y catálogos.

Ejecutar data/sicap_sample_data.sql → carga datos de prueba.

(Opcional) Usar los CSV de /data/csv para integraciones externas.

2. Consultas Operativas

Archivo: sql/consultas_operativas.sql
Incluye ejemplos de:

Facturas por estado (pendiente, glosada, pagada).

Valor total de cuentas radicadas.

Envejecimiento de cartera.

Resumen de cuentas por prestador.

3. Power Automate

Importar power-automate/power_automate_flows_sicap.zip.

Ajustar conectores (SharePoint, Outlook, SQL).

Flujos incluidos:

Recepción de facturas electrónicas.

Validación de RIPS.

Control de NO PBS.

Programación presupuestal y notificación de pagos.

4. Power BI

Dos opciones:

Starter Kit: importa SICAP_PowerBI_Starter_Kit.zip en un nuevo .pbix.

PBIP: abre powerbi/SICAP_PBIP/SICAP.pbip, refresca datos y guarda como .pbix.

Incluye medidas DAX listas:

Saldo pendiente.

Cartera por prestador.

Tiempos de trámite.

% de cuentas glosadas.

5. Documentación

README_OPERATIVO_SICAP.md: guía de implementación (este documento).

PASO_A_PASO_GITHUB.md: subir el repo a GitHub (web o Git).

Acta_Entrega_SICAP.md: plantilla de acta de entrega.

🌍 Impacto esperado

Reducción de errores en la trazabilidad de cuentas.

Mayor transparencia en la auditoría.

Agilidad en la comunicación con prestadores.

Base para escalar hacia automatización con DLTs y agentes de IA en fases futuras.
