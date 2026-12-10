
USE stock_portfolio;

-- 1. Investor Sample Data
INSERT INTO Investor (investor_name, email, cash_balance) VALUES
('Ananya Sharma', 'ananya@gmail.com', 50000),
('Rahul Verma', 'rahul@gmail.com', 75000),
('Priya Reddy', 'priya@gmail.com', 60000),
('Arjun Mehta', 'arjun@gmail.com', 45000),
('Sneha Rao', 'sneha@gmail.com', 90000),
('Karan Patel', 'karan@gmail.com', 55000),
('Neha Gupta', 'neha@gmail.com', 80000),
('Vikram Singh', 'vikram@gmail.com', 65000),
('Aisha Khan', 'aisha@gmail.com', 70000),
('Rohan Das', 'rohan@gmail.com', 40000);

-- 2. Stock Sample Data
INSERT INTO Stock (stock_name, symbol, sector) VALUES
('Reliance Industries', 'RELIANCE', 'Energy'),
('Tata Consultancy Services', 'TCS', 'IT'),
('Infosys', 'INFY', 'IT'),
('HDFC Bank', 'HDFCBANK', 'Banking'),
('ICICI Bank', 'ICICIBANK', 'Banking'),
('Bharti Airtel', 'BHARTIARTL', 'Telecom'),
('ITC Limited', 'ITC', 'FMCG'),
('Wipro', 'WIPRO', 'IT'),
('Tata Motors', 'TATAMOTORS', 'Automobile'),
('Larsen & Toubro', 'LT', 'Infrastructure');

-- 3. Trade Sample Data
INSERT INTO Trade
(investor_id, stock_id, trade_type, quantity, price_per_share) VALUES
(1, 1, 'BUY', 10, 1200),
(1, 2, 'BUY', 5, 3500),
(2, 3, 'BUY', 15, 1500),
(2, 4, 'BUY', 10, 1600),
(3, 5, 'BUY', 20, 1000),
(3, 1, 'SELL', 5, 1250),
(4, 6, 'BUY', 10, 1400),
(5, 7, 'BUY', 25, 450),
(6, 8, 'BUY', 12, 500),
(7, 9, 'BUY', 8, 900);

-- 4. Price History Sample Data
INSERT INTO Price_History
(stock_id, stock_price, price_date) VALUES
(1, 1250, '2026-12-01'),
(2, 3600, '2026-12-01'),
(3, 1550, '2026-12-01'),
(4, 1650, '2026-12-01'),
(5, 1050, '2026-12-01'),
(6, 1450, '2026-12-01'),
(7, 470, '2026-12-01'),
(8, 520, '2026-12-01'),
(9, 950, '2026-12-01'),
(10, 3800, '2026-12-01');
