-- proyecto_ibex — Consultas nivel BASICO e INTERMEDIO

-- 1. Listado de empresas y su sector
SELECT * FROM companies;

-- 2. Ultimas 10 cotizaciones de Inditex, ordenadas por fecha
SELECT Fecha, Open, Close
FROM daily_prices
WHERE Ticker = 'ITX.MC'
ORDER BY Fecha DESC
LIMIT 10;

-- 3. Fechas en las que SAN.MC cerro por encima de 4
SELECT DISTINCT Fecha, Open, Close
FROM daily_prices
WHERE Ticker = 'SAN.MC'
AND Close > 4;

-- 4. Rentabilidad media diaria por empresa
SELECT c.empresa, AVG(dp.Rentabilidad_diaria) AS Rentabilidad_media
FROM daily_prices dp
JOIN companies c ON dp.Ticker = c.ticker
GROUP BY c.empresa;

-- 5. Tickers con volumen medio de negociacion superior a 5.000.000
SELECT Ticker, AVG(Volume) AS volumen_medio
FROM daily_prices
GROUP BY Ticker
HAVING volumen_medio > 5000000;
