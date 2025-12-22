# setup_test_data.py
# Script to set up test data: faculty, class, and student
from app import create_app
from extensions import db
from models import Faculty, Class, Student
from werkzeug.security import generate_password_hash

app = create_app()

with app.app_context():
    # Check if faculty already exists
    faculty = Faculty.query.filter_by(email="teacher@example.com").first()
    if not faculty:
        # Create faculty
        faculty = Faculty(
            name="Dr. Smith",
            email="teacher@example.com",
            password_hash=generate_password_hash("teacher123")
        )
        db.session.add(faculty)
        db.session.commit()
        print("✅ Faculty created:")
        print(f"   Email: teacher@example.com")
        print(f"   Password: teacher123")
    else:
        print("✅ Faculty already exists:")
        print(f"   Email: teacher@example.com")
        print(f"   Password: teacher123")
    
    # Check if class already exists
    class_obj = Class.query.filter_by(faculty_id=faculty.id, course_code="CS101").first()
    if not class_obj:
        # Create class
        class_obj = Class(
            course_code="CS101",
            faculty_id=faculty.id
        )
        db.session.add(class_obj)
        db.session.commit()
        print(f"\n✅ Class created:")
        print(f"   Class ID: {class_obj.id}")
        print(f"   Course Code: CS101")
    else:
        print(f"\n✅ Class already exists:")
        print(f"   Class ID: {class_obj.id}")
        print(f"   Course Code: CS101")
    
    # Check if test student exists
    student = Student.query.filter_by(roll="ST001").first()
    if not student:
        # Create test student
        student = Student(
            roll="ST001",
            name="Test Student",
            email="student@example.com",
            password_hash=generate_password_hash("test123")
        )
        db.session.add(student)
        db.session.commit()
        print(f"\n✅ Test student created:")
        print(f"   Roll: ST001")
        print(f"   Password: test123")
    else:
        print(f"\n✅ Test student already exists:")
        print(f"   Roll: ST001")
        print(f"   Password: test123")
    
    print("\n" + "="*50)
    print("Test Credentials:")
    print("="*50)
    print("\nFaculty Login:")
    print("  Email: teacher@example.com")
    print("  Password: teacher123")
    print(f"  Class ID to use: {class_obj.id}")
    print("\nStudent Login:")
    print("  Roll: ST001")
    print("  Password: test123")
    print("\n" + "="*50)

