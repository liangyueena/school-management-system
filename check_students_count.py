import urllib.request
import json
import ssl

try:
    print("Authenticating...")
    auth_data = json.dumps({"username": "admin", "password": "admin123"}).encode('utf-8')
    req = urllib.request.Request("http://localhost:8081/api/auth/signin", data=auth_data)
    req.add_header('Content-Type', 'application/json')
    
    with urllib.request.urlopen(req) as res:
        token = json.loads(res.read())["token"]
        print("Got Token!")
    
    print("Fetching students...")
    req_students = urllib.request.Request("http://localhost:8081/api/students")
    req_students.add_header('Authorization', f'Bearer {token}')
    
    with urllib.request.urlopen(req_students) as res:
        students = json.loads(res.read())
        print(f"Total students in database: {len(students)}")
        if len(students) > 0:
            print(f"Sample student: {students[0].get('admissionNumber')} - {students[0].get('firstName')} {students[0].get('lastName')}")
            
except Exception as e:
    print(f"Error: {e}")
