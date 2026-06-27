import pandas as pd 
from db_connection import conn,cursor


cursor.execute("Select * from orders")
rows = cursor.fetchall()

col = [col[0] for col in cursor.description]

df = pd.DataFrame(rows,columns=col)

df.to_csv("../output/orders.csv", index=False)

print(f"{len(df)} rows exported successfully!")

cursor.close()
conn.close()