-- proyecto_ibex — Consultas nivel AVANZADO

-- 6. Ranking de empresas por Sharpe (funcion de ventana RANK)
SELECT
    c.empresa,
    fr.Sharpe,
    RANK() OVER (ORDER BY fr.Sharpe DESC) AS ranking
FROM financial_ratios fr
JOIN companies c ON fr.Ticker = c.ticker;

-- 7. Clasificacion de riesgo segun beta (CASE WHEN)
SELECT
    c.empresa,
    fr.Beta,
    CASE
        WHEN fr.Beta > 1 THEN 'Alto'
        ELSE 'Bajo'
    END AS riesgo
FROM financial_ratios fr
JOIN companies c ON fr.Ticker = c.ticker;

-- 8. Empresas con beta superior a 1
SELECT c.empresa, fr.Beta
FROM financial_ratios fr
JOIN companies c ON fr.Ticker = c.ticker
WHERE fr.Beta > 1;

-- 9. Empresas con rentabilidad anual positiva
SELECT fr.Rentabilidad_anual, c.empresa
FROM financial_ratios fr
JOIN companies c ON fr.Ticker = c.ticker
WHERE fr.Rentabilidad_anual > 0;

-- 10. Empresas ordenadas por volatilidad, de mayor a menor
SELECT c.empresa, fr.Volatilidad
FROM financial_ratios fr
JOIN companies c ON fr.Ticker = c.ticker
ORDER BY fr.Volatilidad DESC;

-- 11. Empresas ordenadas por drawdown, de menos severo a mas severo
SELECT fr.Max_drawdown, c.empresa
FROM financial_ratios fr
JOIN companies c ON fr.Ticker = c.ticker
ORDER BY fr.Max_drawdown DESC;

-- 12. Empresas con rentabilidad anual por encima de la media del mercado (subconsulta)
SELECT fr.Rentabilidad_anual, c.empresa
FROM financial_ratios fr
JOIN companies c ON fr.Ticker = c.ticker
WHERE fr.Rentabilidad_anual > (SELECT AVG(Rentabilidad_anual) FROM financial_ratios);

-- 14. Ranking de empresas por Sharpe (funcion de ventana ROW_NUMBER, sin saltos en empates)
SELECT
    c.empresa,
    fr.Sharpe,
    ROW_NUMBER() OVER (ORDER BY fr.Sharpe DESC) AS posicion
FROM financial_ratios fr
JOIN companies c ON fr.Ticker = c.ticker;

-- 15. Rentabilidad de cada empresa junto a la rentabilidad media general (funcion de ventana AVG OVER)
SELECT
    c.empresa,
    fr.Rentabilidad_anual,
    AVG(fr.Rentabilidad_anual) OVER () AS rentabilidad_media_general
FROM financial_ratios fr
JOIN companies c ON fr.Ticker = c.ticker;

-- 16. Empresas con alta rentabilidad y baja volatilidad
SELECT c.empresa, fr.Rentabilidad_anual, fr.Volatilidad
FROM financial_ratios fr
JOIN companies c ON fr.Ticker = c.ticker
WHERE fr.Rentabilidad_anual > 0.1
AND fr.Volatilidad < 0.3;
