@echo off
echo Creating .android directory if needed...
if not exist "C:\Users\dwive\.android" mkdir "C:\Users\dwive\.android"

echo Generating debug.keystore...
if not exist "C:\Users\dwive\.android\debug.keystore" (
    keytool -genkey -v -keystore "C:\Users\dwive\.android\debug.keystore" -storepass android -alias androiddebugkey -keypass android -keyalg RSA -keysize 2048 -validity 10000 -dname "CN=Android Debug,O=Android,C=US"
) else (
    echo Keystore already exists.
)

echo Listing keystore content...
keytool -list -v -keystore "C:\Users\dwive\.android\debug.keystore" -alias androiddebugkey -storepass android -keypass android > keystore_info.txt
echo Done.
