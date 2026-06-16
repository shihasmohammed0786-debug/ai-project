import csv
import psycopg2
import os

# Connection parameters
conn = psycopg2.connect(
    host="localhost",
    port=5432,
    user="postgres",
    password="12345678",
    dbname="Healthcare Operation "
)
conn.autocommit = True
cur = conn.cursor()

data_dir = r"C:\Users\LOQ\OneDrive\Documents\project_data"

# Check current row counts
for table in ['dim_patient', 'dim_neighbourhood', 'fact_appointments']:
    cur.execute(f"SELECT COUNT(*) FROM {table}")
    count = cur.fetchone()[0]
    print(f"{table}: {count} rows")

# 2. Load dim_neighbourhood (with UTF-8 encoding)
cur.execute("SELECT COUNT(*) FROM dim_neighbourhood")
if cur.fetchone()[0] == 0:
    print("\nLoading dim_neighbourhood...")
    with open(os.path.join(data_dir, "dim_neighbourhood.csv"), "r", encoding="utf-8") as f:
        reader = csv.DictReader(f)
        count = 0
        for row in reader:
            cur.execute("""
                INSERT INTO dim_neighbourhood (neighbourhood_id, neighbourhood_name)
                VALUES (%s, %s)
                ON CONFLICT (neighbourhood_id) DO NOTHING
            """, (
                int(row['neighbourhood_id']),
                row['neighbourhood_name']
            ))
            count += 1
        print(f"  Inserted {count} rows")
else:
    print("\ndim_neighbourhood already loaded")

# 3. Load fact_appointments
cur.execute("SELECT COUNT(*) FROM fact_appointments")
if cur.fetchone()[0] == 0:
    print("Loading fact_appointments...")
    with open(os.path.join(data_dir, "fact_appointments.csv"), "r", encoding="utf-8") as f:
        reader = csv.DictReader(f)
        count = 0
        for row in reader:
            patient_id = int(float(row['patient_id']))
            cur.execute("""
                INSERT INTO fact_appointments (appointment_id, patient_id, neighbourhood_id, scheduled_day, appointment_day, wait_days, sms_received, no_show)
                VALUES (%s, %s, %s, %s, %s, %s, %s, %s)
                ON CONFLICT (appointment_id) DO NOTHING
            """, (
                int(row['appointment_id']),
                patient_id,
                int(row['neighbourhood_id']),
                row['scheduled_day'],
                row['appointment_day'],
                int(row['wait_days']),
                int(row['sms_received']),
                int(row['no_show'])
            ))
            count += 1
            if count % 10000 == 0:
                print(f"  ... {count} rows processed")
        print(f"  Inserted {count} rows total")
else:
    print("fact_appointments already loaded")

# Verify
print("\nFinal row counts:")
for table in ['dim_patient', 'dim_neighbourhood', 'fact_appointments']:
    cur.execute(f"SELECT COUNT(*) FROM {table}")
    count = cur.fetchone()[0]
    print(f"  {table}: {count} rows")

cur.close()
conn.close()
print("\nData loading complete!")
