# Análisis financiero de empresas del IBEX 35

Proyecto end-to-end de análisis de datos financieros de 10 empresas del IBEX 35, combinando Excel, SQL, Power BI y Python.

## Motivación

El objetivo de este proyecto es analizar el comportamiento histórico de 10 empresas del IBEX 35 (rentabilidad, volatilidad, riesgo y comparación frente al índice) aplicando un flujo de trabajo completo de analista de datos: desde la limpieza de datos hasta la visualización final, pasando por consultas SQL y un dashboard interactivo.

## Stack tecnológico

- **Excel** — limpieza y preparación inicial de los datos (Power Query)
- **SQL (MySQL Workbench)** — modelado de base de datos y consultas (JOINs, subconsultas, CASE WHEN, funciones de ventana)
- **Power BI** — dashboard interactivo con segmentadores por empresa
- **Python** (pandas, matplotlib) — cálculo de ratios financieros y visualizaciones

## Estructura del repositorio

```
analisis-financiero-ibex-35/
├── README.md
├── requirements.txt
├── Analisis_financiero_Final_Python_FINAL.ipynb
├── data/
│   └── IBEX35_10empresas_limpio.xlsx
├── sql/
│   ├── 00_schema.sql
│   ├── 01_basico_intermedio.sql
│   ├── 02_avanzado.sql
│   └── 03_comparativa_ibex.sql
├── Power.Bi/
│   ├── Proyecto analista IBEX.pbix
│   └── (capturas del dashboard, .png)
└── excelcsvs finales/
    ├── analisis_final.csv
    ├── analisis_final.xlsx
    ├── empresas_ibex.csv
    └── Ratiosibex.csv
```

## Metodología

1. **Limpieza de datos (Excel)** — se descargó el histórico de cotizaciones de 10 empresas del IBEX 35 y se limpió con Power Query.
2. **Modelado y consultas (SQL)** — se creó la base de datos `proyecto_ibex` con 4 tablas (`companies`, `daily_prices`, `ibex_index`, `financial_ratios`) y se escribieron 16 consultas de nivel básico, intermedio y avanzado.
3. **Dashboard (Power BI)** — visualización interactiva de rentabilidad, volatilidad, beta y Sharpe por empresa, con segmentador por ticker y filtro de fechas.
4. **Análisis y visualización (Python)** — cálculo de rentabilidad anualizada, volatilidad, ratio de Sharpe y máximo drawdown por empresa, con gráficos comparativos en matplotlib.

## Hallazgos clave

- **ITX.MC (Inditex)** presenta el mejor ratio de Sharpe (0.64), combinando buena rentabilidad con volatilidad moderada.
- **TEF.MC (Telefónica)** es la única empresa del grupo con rentabilidad anualizada negativa (-3.44%).
- **SAN.MC y BBVA.MC** muestran alta volatilidad y los drawdowns más severos del grupo (en torno a -89%).

## Capturas del dashboard (Power BI)

![Resumen IBEX](Power.Bi/Resumen%20IBEX.png)
*Vista general: KPIs, beta y Sharpe por empresa.*

![Evolución de precios](Power.Bi/Evolución%20de%20precios.png)
*Evolución del precio de cierre frente al índice IBEX, con filtro por empresa y rango de fechas.*

![Riesgo y rentabilidad](Power.Bi/Riesgo%20y%20rentabilidad.png)
*Relación entre rentabilidad anual y volatilidad, y tabla comparativa frente al IBEX.*

> El archivo `.pbix` completo está disponible en `Power.Bi/` — descárgalo y ábrelo con [Power BI Desktop](https://www.microsoft.com/es-es/power-platform/products/power-bi/downloads) (gratuito) para explorar el dashboard de forma interactiva.

### Detalle técnico: medidas DAX

![Modelo DAX detalle técnico](Power.Bi/Modelo%20DAX%20detalle%20técnico.png)
*Medidas DAX utilizadas para calcular Beta, Sharpe y el resto de ratios del dashboard.*

## Cómo ejecutar el notebook

```bash
# Clona el repositorio
git clone https://github.com/<tu-usuario>/analisis-financiero-ibex-35.git
cd analisis-financiero-ibex-35

# Instala las dependencias
pip install -r requirements.txt

# Abre el notebook
jupyter notebook Analisis_financiero_Final_Python_FINAL.ipynb
```

El notebook carga los datos automáticamente desde `data/IBEX35_10empresas_limpio.xlsx`, así que no hace falta cambiar ninguna ruta.

## Contacto

Proyecto realizado por Javier, estudiante de la Universitat de Barcelona (Facultat d'Economia i Empresa).

[LinkedIn](https://www.linkedin.com/in/javier-olive-kuroki-165018412/)
