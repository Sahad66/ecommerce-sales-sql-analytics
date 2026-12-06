from pathlib import Path
import os

import pandas as pd
from dotenv import load_dotenv
from sqlalchemy import create_engine
from sqlalchemy.engine import URL

BASE_DIR = Path(__file__).resolve().parents[1]

load_dotenv(BASE_DIR / ".env")

FILE_PATH = BASE_DIR / "data" / "raw" / "Online Retail.xlsx"

if not FILE_PATH.exists():
    raise FileNotFoundError(
        f"Dataset not found: {FILE_PATH}"
    )

db_password = os.getenv("DB_PASSWORD")

if not db_password:
    raise ValueError("DB_PASSWORD is missing")

url = URL.create(
    drivername="postgresql+psycopg",
    username=os.getenv("DB_USER", "postgres"),
    password=db_password,
    host=os.getenv("DB_HOST", "localhost"),
    port=int(os.getenv("DB_PORT", "5432")),
    database=os.getenv("DB_NAME", "ecommerce_analytics"),
)

engine = create_engine(url)

print("Reading Excel dataset...")

df = pd.read_excel(
    FILE_PATH,
    engine="openpyxl",
    dtype={
        "InvoiceNo": str,
        "StockCode": str,
        "CustomerID": str,
    },
)

df = df.rename(
    columns={
        "InvoiceNo": "invoice_no",
        "StockCode": "stock_code",
        "Description": "description",
        "Quantity": "quantity",
        "InvoiceDate": "invoice_date",
        "UnitPrice": "unit_price",
        "CustomerID": "customer_id",
        "Country": "country",
    }
)

expected_columns = [
    "invoice_no",
    "stock_code",
    "description",
    "quantity",
    "invoice_date",
    "unit_price",
    "customer_id",
    "country",
]

if set(df.columns) != set(expected_columns):
    raise ValueError(
        f"Unexpected columns: {df.columns.tolist()}"
    )

df = df[expected_columns]

source_rows = len(df)

print(f"Source records: {source_rows:,}")

print("Loading data into PostgreSQL...")

with engine.begin() as conn:
    conn.exec_driver_sql(
        "TRUNCATE TABLE raw.online_retail "
        "RESTART IDENTITY"
    )

    df.to_sql(
        name="online_retail",
        con=conn,
        schema="raw",
        if_exists="append",
        index=False,
        chunksize=5000,
        method="multi",
    )

with engine.connect() as conn:
    database_rows = conn.exec_driver_sql(
        "SELECT COUNT(*) FROM raw.online_retail"
    ).scalar_one()

print(f"Database records: {database_rows:,}")

if source_rows != database_rows:
    raise ValueError(
        "Row count reconciliation failed"
    )

print("PASS: Source and database counts match")