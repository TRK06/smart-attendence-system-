# init_db.py
# Script to initialize the database tables
from app import create_app
from extensions import db
from models import Student, Faculty, Class, QRToken, Attendance

app = create_app()

with app.app_context():
    # Create all tables
    db.create_all()
    print("✅ Database tables created successfully!")
    print(f"Database location: {app.config['SQLALCHEMY_DATABASE_URI']}")

