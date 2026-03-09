import requests

print("Logging in as admin...")
login_response = requests.post("http://localhost:8081/api/auth/signin", json={"username": "admin", "password": "admin123"})

if login_response.status_code != 200:
    print(f"Login failed! {login_response.status_code}: {login_response.text}")
    exit(1)

token = login_response.json().get("token")
print(f"Token acquired. Length: {len(token)}")

print("Uploading data...")
file_path = "d:/misc/Java/Student Management System/St. james Convent School Student details.xlsx"
headers = {"Authorization": f"Bearer {token}"}

with open(file_path, "rb") as f:
    files = {"file": f}
    upload_response = requests.post("http://localhost:8081/api/admin/migration/upload-excel", headers=headers, files=files)

print(f"Upload Status: {upload_response.status_code}")
print(f"Response: {upload_response.text}")
