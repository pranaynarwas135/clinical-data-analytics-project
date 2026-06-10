import mysql.connector

def get_connection():
    return mysql.connector.connect(
        host="localhost",
        user="root",
        password="PRANAYNARWAS1234",
        database="ClinicalDataAnalytics"
    )