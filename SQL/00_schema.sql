-- proyecto_ibex — Esquema de la base de datos
-- 4 tablas: companies, daily_prices, ibex_index, financial_ratios

CREATE DATABASE IF NOT EXISTS proyecto_ibex;
USE proyecto_ibex;

-- Tabla de empresas (dimension)
CREATE TABLE companies (
    ticker  VARCHAR(10) PRIMARY KEY,
    empresa VARCHAR(100),
    sector  VARCHAR(50)
);

-- Precios diarios por empresa (hecho principal)
CREATE TABLE daily_prices (
    Fecha                DATE,
    Ticker               VARCHAR(10),
    Open                 DECIMAL(10,4),
    High                 DECIMAL(10,4),
    Low                  DECIMAL(10,4),
    Close                DECIMAL(10,4),
    Adj_Close            DECIMAL(10,4),
    Volume               BIGINT,
    Rentabilidad_diaria  DECIMAL(10,6),
    Maximo_acumulado     DECIMAL(10,4),
    Drawdown             DECIMAL(10,6),
    Rent_indice          DECIMAL(10,6),
    FOREIGN KEY (Ticker) REFERENCES companies(ticker)
);

-- Rentabilidad diaria del indice IBEX (una fila por fecha)
CREATE TABLE ibex_index (
    Fecha       DATE PRIMARY KEY,
    Rent_indice DECIMAL(10,6)
);

-- Ratios financieros calculados por empresa (Excel -> importados)
CREATE TABLE financial_ratios (
    Ticker              VARCHAR(10) PRIMARY KEY,
    Rentabilidad_anual  DECIMAL(10,6),
    Volatilidad         DECIMAL(10,6),
    Sharpe              DECIMAL(10,6),
    Beta                DECIMAL(10,6),
    Max_drawdown        DECIMAL(10,6),
    FOREIGN KEY (Ticker) REFERENCES companies(ticker)
);
