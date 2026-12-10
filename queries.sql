
USE stock_portfolio;

-- QUERY 1: Display all investors
SELECT * FROM Investor;


-- QUERY 2: Display all available stocks
SELECT * FROM Stock;


-- QUERY 3: Display all BUY and SELL transactions
SELECT
    t.trade_id,
    i.investor_name,
    s.stock_name,
    t.trade_type,
    t.quantity,
    t.price_per_share,
    t.trade_date
FROM Trade t
JOIN Investor i ON t.investor_id = i.investor_id
JOIN Stock s ON t.stock_id = s.stock_id;


-- QUERY 4: Calculate current holdings of each investor
SELECT
    i.investor_name,
    s.stock_name,
    SUM(
        CASE
            WHEN t.trade_type = 'BUY' THEN t.quantity
            ELSE -t.quantity
        END
    ) AS total_shares
FROM Trade t
JOIN Investor i ON t.investor_id = i.investor_id
JOIN Stock s ON t.stock_id = s.stock_id
GROUP BY i.investor_id, i.investor_name,
         s.stock_id, s.stock_name
HAVING total_shares > 0;


-- QUERY 5: Calculate total investment by each investor
SELECT
    i.investor_name,
    SUM(
        CASE
            WHEN t.trade_type = 'BUY'
            THEN t.quantity * t.price_per_share
            ELSE 0
        END
    ) AS total_investment
FROM Investor i
JOIN Trade t ON i.investor_id = t.investor_id
GROUP BY i.investor_id, i.investor_name;


-- QUERY 6: Find stocks with prices above 1000
SELECT
    s.stock_name,
    s.symbol,
    p.stock_price
FROM Stock s
JOIN Price_History p ON s.stock_id = p.stock_id
WHERE p.stock_price > 1000;


-- QUERY 7: Find the latest price of each stock
SELECT
    s.stock_name,
    s.symbol,
    p.stock_price,
    p.price_date
FROM Stock s
JOIN Price_History p ON s.stock_id = p.stock_id
WHERE p.price_date = (
    SELECT MAX(p2.price_date)
    FROM Price_History p2
    WHERE p2.stock_id = s.stock_id
);


-- QUERY 8: Count the number of trades for each stock
SELECT
    s.stock_name,
    COUNT(t.trade_id) AS total_trades
FROM Stock s
LEFT JOIN Trade t ON s.stock_id = t.stock_id
GROUP BY s.stock_id, s.stock_name;


-- QUERY 9: Find investors with cash balance above average
SELECT investor_name, cash_balance
FROM Investor
WHERE cash_balance > (
    SELECT AVG(cash_balance)
    FROM Investor
);


-- QUERY 10: Create a view for investor transactions
CREATE VIEW Investor_Trade_View AS
SELECT
    i.investor_name,
    s.stock_name,
    t.trade_type,
    t.quantity,
    t.price_per_share,
    t.trade_date
FROM Investor i
JOIN Trade t ON i.investor_id = t.investor_id
JOIN Stock s ON t.stock_id = s.stock_id;

-- Display the view
SELECT * FROM Investor_Trade_View;
