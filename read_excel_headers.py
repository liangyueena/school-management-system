import zipfile
import xml.etree.ElementTree as ET

# Read the zip archive of the xlsx file to extract the shared strings and sheet1
file_path = 'd:/misc/Java/Student Management System/St. james Convent School Student details.xlsx'

try:
    with zipfile.ZipFile(file_path, 'r') as z:
        # Get shared strings
        shared_strings = []
        if 'xl/sharedStrings.xml' in z.namelist():
            with z.open('xl/sharedStrings.xml') as f:
                tree = ET.parse(f)
                root = tree.getroot()
                namespace = {'ns': root.tag.split('}')[0].strip('{')}
                for t in root.findall('.//ns:t', namespace):
                    shared_strings.append(t.text)

        # Get the first row of sheet1
        with z.open('xl/worksheets/sheet1.xml') as f:
            tree = ET.parse(f)
            root = tree.getroot()
            namespace = {'ns': root.tag.split('}')[0].strip('{')}
            
            # Find the first row
            first_row = root.find('.//ns:row', namespace)
            if first_row is not None:
                print("First row values:")
                for cell in first_row.findall('.//ns:c', namespace):
                    v = cell.find('ns:v', namespace)
                    if v is not None:
                        val = v.text
                        if cell.get('t') == 's' and val.isdigit():
                            val = shared_strings[int(val)]
                        print(f"Cell {cell.get('r')}: {val}")
                        
except Exception as e:
    print(f"Error reading excel: {e}")
