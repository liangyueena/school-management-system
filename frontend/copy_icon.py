import shutil
import os

src = r"C:\Users\dwive\.gemini\antigravity\brain\4e2ce5a8-932f-4ae5-8c24-6418fc48c8c6\media__1772210754064.png"
dst = r"d:\misc\Java\Student Management System\frontend\assets\icon\app_icon.png"

print(f"Checking if source exists: {os.path.exists(src)}")

os.makedirs(os.path.dirname(dst), exist_ok=True)

try:
    shutil.copy2(src, dst)
    print("Python script: Copied image successfully.")
except Exception as e:
    print(f"Python script Error: {e}")
