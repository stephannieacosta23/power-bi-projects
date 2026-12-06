# Cuadro de mando integral de Distribuciones Alborada

Actividad 2 de Fundamentos de Visualización para el Análisis de Datos, Máster Universitario en Inteligencia de Negocio (UNIR).

> **Summary (EN).** Balanced Scorecard for Distribuciones Alborada, a fictional Spanish distributor of industrial cleaning and hygiene products. One overall goal and four specific objectives (financial, customer, internal processes, learning and growth) are measured with eight KPIs built from 1,000 orders placed in 2023. The Power BI page shows each KPI as a year-to-date KPI visual against its 2024 target, with a three-level status card (on target, close, below), slicers by channel, customer type, region and month, and the cause-and-effect chain of the strategy map. Training hours turned out to be the strongest driver of customer satisfaction in the data, while on-time delivery was not.

![Cuadro de mando integral](capturas/cmi_alborada.png)

## Objetivos y KPIs

Objetivo general: crecer en ventas de forma sostenida en 2024 y recuperar la confianza de los clientes con entregas puntuales, información proactiva sobre los pedidos y un equipo formado en procesos digitales.

| Perspectiva | Objetivo | KPI | Base 2023 | Meta 2024 |
|---|---|---|---|---|
| Financiera | Crecer un 10 % en ventas | Ventas | 46.439 € | 51.083 € |
| | | Ticket medio | 46,44 € | 47,83 € |
| Clientes | Satisfacción media de 4,3 / 5 | Satisfacción media | 3,94 | 4,30 |
| | | % clientes satisfechos (media ≥ 4) | 67,6 % | 75,0 % |
| Procesos internos | 85 % a tiempo y ≤ 2,5 días | % entregas a tiempo (sobre entregados) | 69,5 % | 85,0 % |
| | | Tiempo medio de entrega | 3,27 días | ≤ 2,5 días |
| Aprendizaje y crecimiento | 15 h de formación por agente | Horas medias por agente | 10,4 h | 15 h |
| | | % pedidos con agente de 12 h o más | 37,7 % | 70,0 % |

## Hallazgos

- El canal online entrega a tiempo el 52,8 % de los pedidos, frente al 80,0 % de la fuerza comercial.
- La satisfacción pasa de 3,42 con agentes de 5 horas o menos de formación a 4,75 con más de 15 horas (correlación de 0,44).
- Los pedidos entregados a tiempo y los retrasados tienen la misma satisfacción media (3,94), así que la relación entre puntualidad y satisfacción queda como hipótesis por vigilar.
- La base no incluye costes; el margen bruto y el coste logístico por pedido quedan como indicadores pendientes.

## Contenido

| Carpeta | Archivo | Qué es |
|---|---|---|
| `powerbi/` | `Act2_CMI_Distribuciones_Alborada.pbix` | Informe de Power BI con el modelo, las medidas y la página del cuadro de mando |
| `datos/` | `pedidos_2023_distribuciones_alborada.xlsx` | Base de 1.000 pedidos de 2023 (18 columnas) |
| `dax/` | `medidas.dax` | Tabla calendario y todas las medidas: KPIs, metas, acumulados del año y semáforo |
| `powerquery/` | `Pedidos.m` | Consulta de carga y tipado de la base |
| `tema/` | `Tema_CMI_Alborada.json` | Tema de Power BI con los colores por perspectiva y del semáforo |
| `capturas/` | `cmi_alborada.png` | Vista del cuadro de mando |

## Cómo está construido

- **Modelo:** tabla `Pedidos` y tabla `Calendario` (2023-2024) relacionadas por fecha; filtro de página en 2023.
- **Visual KPI con acumulado del año:** el visual toma el último punto del eje de tendencia, así que cada KPI usa su versión YTD para que diciembre equivalga al año completo.
- **Metas por segmento:** las metas de ventas y ticket se calculan sobre la base 2023 del segmento filtrado; las demás son comunes a toda la empresa.
- **Semáforo de tres niveles:** el visual KPI solo distingue verde y rojo, y una tarjeta bajo cada KPI añade el nivel intermedio con color y texto.

## Abrir el archivo

Abre el `.pbix` con una versión actual de Power BI Desktop. Si no encuentra la base, ve a Transform data → Data source settings → Change source y apunta al Excel de `datos/`.
