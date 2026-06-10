import matplotlib.pyplot as plt
from db_connection import get_connection

conn = get_connection()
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

plt.figure()
plt.pie(sizes, labels=labels, autopct="%1.1f%%")
plt.title("Patient Gender Distribution")
plt.show()

cursor.close()
conn.close()