
USE stock_portfolio;

-- Use REPEATABLE READ isolation level
SET SESSION TRANSACTION ISOLATION LEVEL REPEATABLE READ;


-- TRANSACTION 1: Successful BUY transaction (COMMIT)

DELIMITER //

CREATE PROCEDURE Buy_Shares(
    IN p_investor_id INT,
    IN p_stock_id INT,
    IN p_quantity INT,
    IN p_price DECIMAL(12,2)
)
BEGIN
    DECLARE v_cash DECIMAL(15,2);

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    -- Lock investor balance
    SELECT cash_balance INTO v_cash
    FROM Investor
    WHERE investor_id = p_investor_id
    FOR UPDATE;

    -- Check available cash
    IF v_cash IS NULL OR p_quantity <= 0
       OR p_price <= 0
       OR v_cash < (p_quantity * p_price) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Insufficient balance or invalid input';
    END IF;

    -- Deduct cash
    UPDATE Investor
    SET cash_balance = cash_balance - (p_quantity * p_price)
    WHERE investor_id = p_investor_id;

    -- Record BUY trade
    INSERT INTO Trade
    (investor_id, stock_id, trade_type,
     quantity, price_per_share)
    VALUES
    (p_investor_id, p_stock_id, 'BUY',
     p_quantity, p_price);

    COMMIT;
END //

DELIMITER ;


-- TRANSACTION 2: Successful BUY example
CALL Buy_Shares(1, 3, 2, 1500);

-- Check updated balance and trade
SELECT * FROM Investor WHERE investor_id = 1;
SELECT * FROM Trade WHERE investor_id = 1;


-- TRANSACTION 3: ROLLBACK demonstration
-- This transaction attempts to buy shares
-- worth more than the available balance.

-- The procedure automatically rolls back
-- when the balance is insufficient.

CALL Buy_Shares(1, 3, 1000, 1500);

-- Check that no failed trade was recorded
SELECT * FROM Investor WHERE investor_id = 1;
SELECT * FROM Trade WHERE investor_id = 1;
