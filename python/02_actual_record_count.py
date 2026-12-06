import pandas as pd
from pathlib import Path

file_path = Path("data/raw/Online Retail.xlsx")

df = pd.read_excel(file_path)

print("Source Records:", len(df))