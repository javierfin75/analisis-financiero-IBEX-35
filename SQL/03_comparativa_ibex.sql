-- proyecto_ibex — Comparativa empresas vs IBEX

-- 13. Rentabilidad diaria de cada empresa frente a la rentabilidad diaria del IBEX (doble JOIN)
SELECT
    c.empresa,
    dp.Fecha,
    dp.Rentabilidad_diaria AS rent_empresa,
    ix.Rent_indice AS rent_ibex,
    dp.Rentabilidad_diaria - ix.Rent_indice AS diferencia
FROM daily_prices dp
JOIN companies c ON dp.Ticker = c.ticker
JOIN ibex_index ix ON dp.Fecha = ix.Fecha
ORDER BY dp.Fecha DESC
LIMIT 20;
