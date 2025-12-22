# config.py
import os
from dotenv import load_dotenv
load_dotenv()  # loads .env file if present

# Support both SQLite (for development) and MySQL (for production)
DB_TYPE = os.getenv("DB_TYPE", "sqlite").lower()

if DB_TYPE == "sqlite":
    # SQLite database (no installation needed, easier for development)
    DB_NAME = os.getenv("DB_NAME", "attendance_db")
    SQLALCHEMY_DATABASE_URI = f"sqlite:///{DB_NAME}.db"
else:
    # MySQL database (for production)
    DB_USER = os.getenv("DB_USER", "attendance_user")
    DB_PASS = os.getenv("DB_PASS", "attpass")
    DB_HOST = os.getenv("DB_HOST", "localhost")
    DB_NAME = os.getenv("DB_NAME", "attendance_db")
    SQLALCHEMY_DATABASE_URI = f"mysql+pymysql://{DB_USER}:{DB_PASS}@{DB_HOST}/{DB_NAME}"

JWT_SECRET_KEY = os.getenv("JWT_SECRET_KEY", "super-secret-change-me")
COLLEGE_LAT = float(os.getenv("COLLEGE_LAT", "12.9715987"))
COLLEGE_LON = float(os.getenv("COLLEGE_LON", "77.594566"))
ALLOWED_RADIUS_METERS = float(os.getenv("ALLOWED_RADIUS_METERS", "100"))
QR_DEFAULT_DURATION_MIN = int(os.getenv("QR_DEFAULT_DURATION_MIN", "2"))

SQLALCHEMY_TRACK_MODIFICATIONS = False
