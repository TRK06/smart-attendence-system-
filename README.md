# Smart Attendance System

A QR code-based attendance system with Flask backend and Flutter mobile app.

## Project Structure

```
smart_attendance/
├── app.py                 # Flask application entry point
├── config.py             # Configuration settings
├── models.py             # Database models
├── extensions.py         # Flask extensions (SQLAlchemy, JWT, etc.)
├── utils.py              # Utility functions
├── qr_utils.py           # QR code utilities
├── wsgi.py               # WSGI entry point for production
├── requirements.txt      # Python dependencies
├── init_db.sql           # Database initialization script
├── routes/               # API route blueprints
│   ├── auth_routes.py    # Authentication endpoints
│   ├── attendance_routes.py  # Attendance endpoints
│   ├── faculty_routes.py     # Faculty endpoints
│   └── qr_routes.py          # QR code endpoints
└── lib/                  # Flutter application
    ├── main.dart         # Flutter entry point
    ├── screens/          # UI screens
    │   ├── login_screen.dart
    │   ├── home_screen.dart
    │   └── qr_scanner.dart
    └── services/         # Service classes
        ├── api_service.dart
        ├── device_service.dart
        └── location_service.dart
```

## Features

- **QR Code Attendance**: Faculty generates QR codes, students scan to mark attendance
- **Location Verification**: Attendance only valid within college radius
- **Device Tracking**: Each student's device is registered and verified
- **JWT Authentication**: Secure token-based authentication
- **Role-based Access**: Separate endpoints for students and faculty

## Prerequisites

### Backend
- Python 3.8+
- MySQL 5.7+ or MariaDB
- pip (Python package manager)

### Frontend
- Flutter SDK 2.18.0+
- Android Studio / Xcode (for mobile development)
- Dart SDK

## Installation & Setup

### Backend Setup

1. **Install Python dependencies:**
   ```bash
   # On Windows, use:
   py -m pip install -r requirements.txt
   
   # On Linux/Mac, use:
   pip install -r requirements.txt
   ```

2. **Set up MySQL database:**
   - Install MySQL/MariaDB
   - Create database user (or use root)
   - Run the initialization script:
   ```bash
   mysql -u root -p < init_db.sql
   ```
   Or manually:
   ```sql
   CREATE DATABASE attendance_db;
   USE attendance_db;
   -- Then run the SQL from init_db.sql
   ```

3. **Configure environment variables:**
   Create a `.env` file in the root directory:
   ```env
   DB_USER=attendance_user
   DB_PASS=attpass
   DB_HOST=localhost
   DB_NAME=attendance_db
   JWT_SECRET_KEY=your-secret-key-here
   COLLEGE_LAT=12.9715987
   COLLEGE_LON=77.594566
   ALLOWED_RADIUS_METERS=100
   QR_DEFAULT_DURATION_MIN=2
   ```

4. **Initialize database tables:**
   ```bash
   flask db init
   flask db migrate -m "Initial migration"
   flask db upgrade
   ```

5. **Run the Flask server:**
   ```bash
   # On Windows, use:
   py app.py
   
   # On Linux/Mac, use:
   python app.py
   ```
   The server will start on `http://0.0.0.0:5000`

### Frontend Setup

1. **Install Flutter dependencies:**
   ```bash
   flutter pub get
   ```

2. **Configure backend URL:**
   Create a `.env` file in the `lib/` directory:
   ```env
   BACKEND_BASE=http://10.0.2.2:5000
   ```
   Note: Use `10.0.2.2` for Android emulator, `localhost` for iOS simulator, or your computer's IP for physical device.

3. **Run the Flutter app:**
   ```bash
   flutter run
   ```

## API Endpoints

### Authentication
- `POST /api/auth/register_student` - Register a new student
- `POST /api/auth/register_faculty` - Register a new faculty member
- `POST /api/auth/login` - Login (returns JWT token)

### QR Code
- `POST /api/qr/generate` - Generate QR code (Faculty only)
- `GET /api/qr/image/<token>` - Get QR code image

### Attendance
- `POST /api/validate_token` - Validate QR token and mark attendance (Student only)

### Faculty
- `GET /api/faculty/attendance_list/<class_id>` - Get attendance list (Faculty only)

## Usage

1. **Register Users:**
   ```bash
   # Register a student
   curl -X POST http://localhost:5000/api/auth/register_student \
     -H "Content-Type: application/json" \
     -d '{"roll":"ST001","name":"John Doe","password":"pass123","email":"john@example.com"}'
   
   # Register faculty
   curl -X POST http://localhost:5000/api/auth/register_faculty \
     -H "Content-Type: application/json" \
     -d '{"name":"Dr. Smith","email":"smith@example.com","password":"pass123"}'
   ```

2. **Login:**
   ```bash
   curl -X POST http://localhost:5000/api/auth/login \
     -H "Content-Type: application/json" \
     -d '{"role":"student","username":"ST001","password":"pass123"}'
   ```

3. **Generate QR Code (Faculty):**
   ```bash
   curl -X POST http://localhost:5000/api/qr/generate \
     -H "Content-Type: application/json" \
     -H "Authorization: Bearer <faculty_token>" \
     -d '{"class_id":1,"duration_minutes":5}'
   ```

4. **Mark Attendance (Student):**
   - Use the Flutter app to scan the QR code
   - The app automatically sends location and device info

## Troubleshooting

### Backend Issues

1. **Database Connection Error:**
   - Check MySQL is running: `mysql -u root -p`
   - Verify credentials in `.env` file
   - Ensure database exists: `CREATE DATABASE attendance_db;`

2. **Import Errors:**
   - Ensure all files are in correct directories
   - Check that `routes/__init__.py` exists
   - Verify Python path includes project root

3. **Module Not Found:**
   - Install missing packages: `pip install -r requirements.txt`
   - Check virtual environment is activated

### Frontend Issues

1. **Backend Connection Error:**
   - Verify backend is running on correct port
   - Check `.env` file has correct `BACKEND_BASE` URL
   - For physical device, use computer's IP instead of `localhost`

2. **QR Scanner Not Working:**
   - Grant camera permissions
   - Test on physical device (emulator may have issues)

3. **Location Error:**
   - Grant location permissions
   - Enable location services on device

## Development Notes

- Backend uses Flask with SQLAlchemy ORM
- JWT tokens expire (default 24 hours)
- QR tokens expire based on `QR_DEFAULT_DURATION_MIN`
- Device ID is registered on first attendance
- Location is verified using Haversine formula

## Production Deployment

1. Use `gunicorn` or `uwsgi` with `wsgi.py`
2. Set strong `JWT_SECRET_KEY` in environment
3. Use production database (not SQLite)
4. Enable HTTPS
5. Configure CORS properly
6. Set up proper logging

## License

[Add your license here]

