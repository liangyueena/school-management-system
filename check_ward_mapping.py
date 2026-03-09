"""
Diagnostic script: Query the running backend API to check student-parent data.
Uses urllib (confirmed working from check_students_count.py).
"""
import urllib.request
import json

BASE_URL = "http://192.168.1.11:8081/api"

try:
    # 1. Authenticate as Admin to get a token
    print("=" * 60)
    print("  Step 1: Authenticating as Admin...")
    print("=" * 60)
    auth_data = json.dumps({"username": "admin", "password": "admin123"}).encode('utf-8')
    req = urllib.request.Request(f"{BASE_URL}/auth/signin", data=auth_data)
    req.add_header('Content-Type', 'application/json')
    
    with urllib.request.urlopen(req) as res:
        auth_response = json.loads(res.read())
        token = auth_response["token"]
        print(f"  Got Token: {token[:20]}...")

    # 2. Fetch ALL students and inspect their parent field
    print("\n" + "=" * 60)
    print("  Step 2: Fetching all students...")
    print("=" * 60)
    req_students = urllib.request.Request(f"{BASE_URL}/students")
    req_students.add_header('Authorization', f'Bearer {token}')
    
    with urllib.request.urlopen(req_students) as res:
        students = json.loads(res.read())
        print(f"  Total students: {len(students)}")
        
        with_parent = [s for s in students if s.get('parent') is not None]
        without_parent = [s for s in students if s.get('parent') is None]
        print(f"  Students WITH parent linked: {len(with_parent)}")
        print(f"  Students WITHOUT parent: {len(without_parent)}")
        
        if with_parent:
            print("\n  Sample students WITH parent:")
            for s in with_parent[:5]:
                p = s['parent']
                print(f"    Student: {s.get('name', 'N/A')} (Adm: {s.get('admissionNumber', 'N/A')})")
                print(f"      Parent: {p.get('name', 'N/A')}, Phone: {p.get('phone', 'N/A')}")
        
        if without_parent:
            print("\n  Sample students WITHOUT parent:")
            for s in without_parent[:3]:
                print(f"    Student: {s.get('name', 'N/A')} (Adm: {s.get('admissionNumber', 'N/A')})")
        
        # 3. Print all unique parent phones
        print("\n" + "=" * 60)
        print("  Step 3: All unique parent phone numbers")
        print("=" * 60)
        parent_phones = set()
        for s in with_parent:
            phone = s['parent'].get('phone', '')
            parent_phones.add(phone)
        
        if parent_phones:
            for ph in sorted(parent_phones):
                # Count how many students have this parent phone
                count = sum(1 for s in with_parent if s['parent'].get('phone') == ph)
                parent_name = next(s['parent'].get('name', 'N/A') for s in with_parent if s['parent'].get('phone') == ph)
                print(f"    Phone: {ph} | Parent: {parent_name} | Wards: {count}")
        else:
            print("    NO parent phones found — this is the problem!")

except Exception as e:
    print(f"\nERROR: {e}")
    import traceback
    traceback.print_exc()
