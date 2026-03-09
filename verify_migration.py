import urllib.request
import urllib.parse
import json
import mimetypes
import uuid

def upload_file(url, file_path, token):
    boundary = uuid.uuid4().hex
    
    with open(file_path, 'rb') as f:
        file_content = f.read()
        
    filename = file_path.split("/")[-1]
    
    # Construct multipart form body
    body = bytearray()
    body.extend(f"--{boundary}\r\n".encode())
    body.extend(f'Content-Disposition: form-data; name="file"; filename="{filename}"\r\n'.encode())
    body.extend(b'Content-Type: application/vnd.openxmlformats-officedocument.spreadsheetml.sheet\r\n\r\n')
    body.extend(file_content)
    body.extend(f"\r\n--{boundary}--\r\n".encode())
    
    req = urllib.request.Request(url, data=body)
    req.add_header('Authorization', f'Bearer {token}')
    req.add_header('Content-Type', f'multipart/form-data; boundary={boundary}')
    req.add_header('Content-Length', str(len(body)))
    
    return urllib.request.urlopen(req)

try:
    print("Starting API test with urllib...")
    # Login
    auth_data = json.dumps({"username": "admin", "password": "admin123"}).encode('utf-8')
    req = urllib.request.Request("http://localhost:8080/api/auth/signin", data=auth_data)
    req.add_header('Content-Type', 'application/json')
    
    with urllib.request.urlopen(req) as res:
        token = json.loads(res.read())["token"]
        print("Got Token!")
    
    # Upload
    file_path = "d:/misc/Java/Student Management System/St. james Convent School Student details.xlsx"
    with upload_file("http://localhost:8080/api/admin/migration/upload-excel", file_path, token) as res:
        status = res.status
        content = res.read().decode('utf-8')
        
    with open("migration_result.txt", "w") as out:
        out.write(f"Status: {status}\n")
        out.write(f"Response: {content}\n")
        
    print("Test complete. Results written to migration_result.txt")
except Exception as e:
    with open("migration_result.txt", "w") as out:
        out.write(f"Error: {e}\n")
    print(f"Error: {e}")
