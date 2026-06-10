import mysql.connector
import matplotlib.pyplot as plt

conn = mysql.connector.connect(
    host="localhost",
    user="root",
    password="PRANAYNARWAS1234",
    database="ClinicalDataAnalytics"
)

cursor = conn.cursor()

cursor.execute("""
SELECT gender, COUNT(*)
FROM patients
GROUP BY gender
""")

data = cursor.fetchall()

labels = []
sizes = []

for row in data:
    labels.append(row[0])
    sizes.append(row[1])

plt.pie(sizes, labels=labels, autopct='%1.1f%%')
plt.title("Patient Distribution by Gender")
plt.show()

cursor.close()
conn.close()
from db_connection import get_connection

conn = get_connection()
cursor = conn.cursor()

cursor.execute("SELECT COUNT(*) FROM patients")
result = cursor.fetchone()

print("Total Patients in Study:", result[0])

cursor.close()
conn.close()