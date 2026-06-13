import csv
import random
import os
import sys

NUM_ROWS = 50

COLUMNS = ["USER_ID", "AGE", "SCORE", "STATUS"]

def generate_row():
    return {
        "USER_ID": random.randint(1000, 9999),
        "AGE": round(random.uniform(18.0, 65.0), 2),
        "SCORE": random.randint(0, 100),
        "STATUS": random.choice(["Active", "Banned", "Premium"]),
    }

OUTPUT_DIR = sys.argv[1] if len(sys.argv) > 1 else "/data"
OUTPUT_FILE = os.path.join(OUTPUT_DIR, "data.csv")

os.makedirs(OUTPUT_DIR, exist_ok=True)

rows = [generate_row() for _ in range(NUM_ROWS)]

with open(OUTPUT_FILE, "w", newline="", encoding="utf-8") as f:
    writer = csv.DictWriter(f, fieldnames=COLUMNS)
    writer.writeheader()
    writer.writerows(rows)