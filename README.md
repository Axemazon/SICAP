# SICAP

Prototipo para el seguimiento de cuentas médicas: base de datos en SQL Server, flujos de Power Automate y tablero en Power BI.

## Qué hay en el repositorio

| Ruta | Contenido |
| --- | --- |
| `sql/sicap_schema.sql` | Esquema simplificado con dos tablas: `Prestadores` y `Cuentas` |
| `data/sample_data.csv` | Datos de ejemplo |
| `power-automate/flows_overview.txt` | Lista de los flujos previstos |
| `powerbi/starter_kit.txt` | Lista de los componentes del tablero |
| `docs/` | Guía operativa y guía de uso del repositorio |

## Cómo probarlo

1. Ejecuta `sql/sicap_schema.sql` en una base de datos SQL Server.
2. Registra los prestadores en `Prestadores`.
3. Carga las cuentas de `data/sample_data.csv`, cambiando el nombre de cada prestador por su `Id`.

## Estado

Es un prototipo. Los flujos de Power Automate y el tablero de Power BI están descritos, pero sus archivos todavía no están en el repositorio.
