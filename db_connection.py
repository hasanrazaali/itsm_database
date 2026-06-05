import mysql.connector

conn = mysql.connector.connect(
    host='localhost',
    user='root',
    password='All@hisgr8_BIA',
    database='itsm'
)

cursor = conn.cursor()

print('Database Connected Successfully')