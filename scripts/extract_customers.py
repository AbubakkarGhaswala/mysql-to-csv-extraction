import pandas as pd
from db_connection import conn, cursor

# Fetch all customer data
cursor.execute("SELECT * FROM customers")
rows = cursor.fetchall()

# Get only column names
columns = [col[0] for col in cursor.description]

# Create DataFrame
df = pd.DataFrame(rows, columns=columns)

# Export to CSV
df.to_csv("../output/customers.csv", index=False)

print(f"{len(df)} rows exported successfully!")

# Close resources
cursor.close()
conn.close()