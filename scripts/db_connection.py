import mysql.connector

# 1. Connect to your local server
conn = mysql.connector.connect(
    host="localhost",
    port=3306,
    user="root",
    password="your_password",
    database="your_db_name"
)



cursor = conn.cursor()
