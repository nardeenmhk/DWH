CREATE SCHEMA IF NOT EXISTS staging;
CREATE SCHEMA IF NOT EXISTS dw;

CREATE TABLE IF NOT EXISTS staging.stg_customers (
    customer_id   VARCHAR(50),
    customer_name VARCHAR(150),
    city          VARCHAR(100),
    gender        VARCHAR(30),
    loaded_at     TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS staging.stg_products (
    product_id   VARCHAR(50),
    product_name VARCHAR(200),
    category     VARCHAR(100),
    brand        VARCHAR(100),
    loaded_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS staging.stg_stores (
    store_id   VARCHAR(50),
    store_name VARCHAR(150),
    city       VARCHAR(100),
    loaded_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS staging.stg_sales (
    order_id     VARCHAR(50),
    order_date   VARCHAR(30),
    customer_id  VARCHAR(50),
    product_id   VARCHAR(50),
    store_id     VARCHAR(50),
    quantity     VARCHAR(30),
    unit_price   VARCHAR(30),
    total_amount VARCHAR(30),
    loaded_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS dw.dim_customer (
    customer_sk   SERIAL PRIMARY KEY,
    customer_id   VARCHAR(20)  NOT NULL UNIQUE,
    customer_name VARCHAR(120) NOT NULL DEFAULT 'Unknown Customer',
    city          VARCHAR(60)  NOT NULL DEFAULT 'Unknown',
    gender        VARCHAR(20)  NOT NULL DEFAULT 'Unknown'
);

CREATE TABLE IF NOT EXISTS dw.dim_product (
    product_sk   SERIAL PRIMARY KEY,
    product_id   VARCHAR(20)  NOT NULL UNIQUE,
    product_name VARCHAR(150) NOT NULL,
    category     VARCHAR(80)  NOT NULL DEFAULT 'Unknown',
    brand        VARCHAR(80)  NOT NULL DEFAULT 'Unknown'
);

CREATE TABLE IF NOT EXISTS dw.dim_store (
    store_sk   SERIAL PRIMARY KEY,
    store_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS dw.dim_date (
    date_sk      INT         PRIMARY KEY,
    full_date    DATE        NOT NULL UNIQUE,
    year         INT         NOT NULL,
    quarter      INT         NOT NULL,
    month        INT         NOT NULL,
    month_name   VARCHAR(20) NOT NULL,
    day          INT         NOT NULL,
    day_of_week  VARCHAR(15) NOT NULL
);

CREATE TABLE IF NOT EXISTS dw.fact_sales (
    sales_sk     BIGSERIAL PRIMARY KEY,
    order_id     INT            NOT NULL,
    date_sk      INT            NOT NULL REFERENCES dw.dim_date(date_sk),
    customer_sk  INT            NOT NULL REFERENCES dw.dim_customer(customer_sk),
    product_sk   INT            NOT NULL REFERENCES dw.dim_product(product_sk),
    store_sk     INT            NOT NULL REFERENCES dw.dim_store(store_sk),
    quantity     INT            NOT NULL,
    unit_price   NUMERIC(12,2)  NOT NULL,
    total_amount NUMERIC(14,2)  NOT NULL
);




DROP TABLE IF EXISTS staging.stg_sales;

CREATE TABLE staging.stg_sales (
    order_id     VARCHAR(50),
    order_date   VARCHAR(30),
    customer_id  VARCHAR(50),
    product_id   VARCHAR(50),
    store_name   VARCHAR(100),
    quantity     VARCHAR(30),
    unit_price   VARCHAR(30),
    total_amount VARCHAR(30),
    loaded_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


SELECT COUNT(*) AS total_rows,
       COUNT(customer_sk) AS has_customer,
       COUNT(product_sk) AS has_product,
       COUNT(store_sk) AS has_store,
       COUNT(date_sk) AS has_date
FROM dw.fact_sales;