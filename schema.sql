
CREATE DATABASE stock_portfolio;
USE stock_portfolio;

-- 1. Investor Table
CREATE TABLE Investor (
    investor_id INT PRIMARY KEY AUTO_INCREMENT,
    investor_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    cash_balance DECIMAL(15,2) NOT NULL DEFAULT 0,
    CHECK (cash_balance >= 0)
);

-- 2. Stock Table
CREATE TABLE Stock (
    stock_id INT PRIMARY KEY AUTO_INCREMENT,
    stock_name VARCHAR(100) NOT NULL,
    symbol VARCHAR(20) UNIQUE NOT NULL,
    sector VARCHAR(50) NOT NULL
);

-- 3. Trade Table
CREATE TABLE Trade (
    trade_id INT PRIMARY KEY AUTO_INCREMENT,
    investor_id INT NOT NULL,
    stock_id INT NOT NULL,
    trade_type ENUM('BUY', 'SELL') NOT NULL,
    quantity INT NOT NULL,
    price_per_share DECIMAL(12,2) NOT NULL,
    trade_date DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (investor_id)
        REFERENCES Investor(investor_id),

    FOREIGN KEY (stock_id)
        REFERENCES Stock(stock_id),

    CHECK (quantity > 0),
    CHECK (price_per_share > 0)
);

-- 4. Price History Table
CREATE TABLE Price_History (
    price_id INT PRIMARY KEY AUTO_INCREMENT,
    stock_id INT NOT NULL,
    stock_price DECIMAL(12,2) NOT NULL,
    price_date DATE NOT NULL,

    FOREIGN KEY (stock_id)
        REFERENCES Stock(stock_id),

    CHECK (stock_price > 0)
);
