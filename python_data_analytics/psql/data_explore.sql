-- Show table schema 
\d+ retail;

-- Show first 10 rows
SELECT * FROM retail limit 10;

-- Check # of records
SELECT COUNT(*) FROM retail;

-- number of clients (e.g. unique client ID)
SELECT COUNT(DISTINCT customer_id) FROM retail;

-- Invoice date range (e.g. max/min dates)
SELECT max(invoice_date), min(invoice_date)  FROM retail;

-- Number of SKU/merchants (e.g. unique stock code)
SELECT COUNT(DISTINCT stock_code) FROM retail;
    
-- Calculate average invoice amount excluding invoices with a negative amount (e.g. canceled orders have negative amount)
SELECT AVG(invoice_amount) FROM 
				(SELECT
			        invoice_no,
			        SUM(unit_price * quantity) AS invoice_amount
			    FROM retail
			    GROUP BY invoice_no
			    HAVING SUM(unit_price * quantity) > 0
			) AS invoice_totals;
    
-- Calculate total revenue (e.g. sum of unit_price * quantity)
SELECT sum(unit_price * quantity) FROM retail;

    
-- Calculate total revenue by YYYYMM
SELECT
    CAST(EXTRACT(YEAR FROM invoice_date) AS INTEGER) * 100
        + CAST(EXTRACT(MONTH FROM invoice_date) AS INTEGER) AS yyyymm,
    SUM(unit_price * quantity)
FROM retail
GROUP BY yyyymm
ORDER BY yyyymm;
