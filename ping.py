import urllib.request
import json
import uuid

try:
    print("Starting Ping test with urllib...")
    # Login
    auth_data = json.dumps({"username": "admin", "password": "admin123"}).encode('utf-8')
    req = urllib.request.Request("http://localhost:8080/api/auth/signin", data=auth_data)
    req.add_header('Content-Type', 'application/json')
    
    with urllib.request.urlopen(req) as res:
        token = json.loads(res.read())["token"]
        print("Got Token!")
    
    # Ping
    req_ping = urllib.request.Request("http://localhost:8080/api/admin/migration/ping")
    req_ping.add_header('Authorization', f'Bearer {token}')
    
    with urllib.request.urlopen(req_ping) as res:
        status = res.status
        content = res.read().decode('utf-8')
        print(f"Ping Status: {status}")
        print(f"Ping Content: {content}")

except Exception as e:
    print(f"Error: {e}")
