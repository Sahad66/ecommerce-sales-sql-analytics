--create table 
CREATE TABLE IF NOT EXISTS raw.online_retail (
    raw_row_id BIGINT GENERATED ALWAYS AS IDENTITY
        PRIMARY KEY,

    invoice_no TEXT,
    stock_code TEXT,
    description TEXT,
    quantity INTEGER,
    invoice_date TIMESTAMP,
    unit_price NUMERIC(12, 4),
    customer_id TEXT,
    country TEXT
);