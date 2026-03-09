package com.school.backend.service;

import com.school.backend.entity.*;
import com.school.backend.enums.Role;
import com.school.backend.repository.*;
import org.apache.poi.ss.usermodel.*;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.transaction.annotation.Transactional;

import java.io.IOException;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

@Service
public class BulkImportService {
    @Autowired
    StudentRepository studentRepository;
    @Autowired
    SchoolClassRepository classRepository;
    @Autowired
    ParentRepository parentRepository;
    @Autowired
    UserRepository userRepository;
    @Autowired
    PasswordEncoder encoder;

    @Transactional
    public void save(MultipartFile file) {
        try {
            Workbook workbook = new XSSFWorkbook(file.getInputStream());
            Sheet sheet = workbook.getSheetAt(0);
            Iterator<Row> rows = sheet.iterator();

            List<Student> students = new ArrayList<>();

            Row headerRow = sheet.getRow(0);
            if (headerRow == null) {
                throw new RuntimeException("No header row found in Excel");
            }
            java.util.Map<String, Integer> columnMap = extractColumnMap(headerRow);

            int rowNumber = 0;
            while (rows.hasNext()) {
                Row currentRow = rows.next();

                // Skip header
                if (rowNumber == 0) {
                    rowNumber++;
                    continue;
                }

                String admNo = getSafeCellValue(currentRow, columnMap.get("admNo"));
                String name = getSafeCellValue(currentRow, columnMap.get("name"));
                String rollNo = getSafeCellValue(currentRow, columnMap.get("rollNo"));

                String classNameRaw = getSafeCellValue(currentRow, columnMap.get("class"));
                String gradeRaw = getSafeCellValue(currentRow, columnMap.get("grade"));
                String sectionRaw = getSafeCellValue(currentRow, columnMap.get("section"));

                String parentName = getSafeCellValue(currentRow, columnMap.get("parentName"));
                String parentPhone = getSafeCellValue(currentRow, columnMap.get("phone"));

                if (admNo == null || admNo.isEmpty())
                    continue; // Skip empty rows

                String finalGrade;
                String finalSection;
                if (!classNameRaw.isEmpty()) {
                    if (classNameRaw.contains(" ")) {
                        String[] parts = classNameRaw.split(" ", 2);
                        finalGrade = parts[0];
                        finalSection = parts[1].trim();
                    } else {
                        finalGrade = classNameRaw;
                        finalSection = sectionRaw.isEmpty() ? "A" : sectionRaw;
                    }
                } else {
                    finalGrade = gradeRaw;
                    finalSection = sectionRaw.isEmpty() ? "A" : sectionRaw;
                }

                // 1. Check/Create Class
                SchoolClass schoolClass = classRepository.findByGradeAndSection(finalGrade, finalSection)
                        .orElseGet(() -> {
                            SchoolClass newClass = new SchoolClass();
                            newClass.setGrade(finalGrade);
                            newClass.setSection(finalSection);
                            return classRepository.save(newClass);
                        });

                // 2. Check/Create Parent
                Parent parent = parentRepository.findByPhone(parentPhone)
                        .orElseGet(() -> {
                            // Create User for Parent
                            User user = new User();
                            user.setUsername(parentPhone); // Using phone as username
                            user.setPassword(encoder.encode("123456")); // Default password
                            user.setRole(Role.PARENT);
                            userRepository.save(user);

                            Parent newParent = new Parent();
                            newParent.setName(parentName);
                            newParent.setPhone(parentPhone);
                            newParent.setUser(user);
                            return parentRepository.save(newParent);
                        });

                // 3. Create Student
                if (studentRepository.findByAdmissionNumber(admNo).isEmpty()) {
                    Student student = new Student();
                    student.setAdmissionNumber(admNo);
                    student.setName(name);
                    student.setRollNo(rollNo);
                    student.setSchoolClass(schoolClass);
                    student.setParent(parent);

                    // Create User for Student? (Optional, maybe not needed if they don't log in
                    // yet)
                    // For now, leaving student user null to match logic that parents login.

                    students.add(student);
                }
                rowNumber++;
            }

            studentRepository.saveAll(students);
            workbook.close();

        } catch (IOException e) {
            throw new RuntimeException("fail to parse Excel file: " + e.getMessage());
        }
    }

    private java.util.Map<String, Integer> extractColumnMap(Row headerRow) {
        java.util.Map<String, Integer> map = new java.util.HashMap<>();
        for (Cell cell : headerRow) {
            if (cell == null)
                continue;
            String header = getCellValue(cell).trim().toLowerCase();
            int colIdx = cell.getColumnIndex();

            if (header.contains("adm") || header.contains("admission")) {
                map.put("admNo", colIdx);
            } else if (header.equals("name") || header.equals("student name") || header.equals("student")) {
                map.put("name", colIdx);
            } else if (header.equals("class")) {
                map.put("class", colIdx);
            } else if (header.equals("grade")) {
                map.put("grade", colIdx);
            } else if (header.equals("section") || header.equals("sec")) {
                map.put("section", colIdx);
            } else if (header.contains("roll")) {
                map.put("rollNo", colIdx);
            } else if (header.contains("father") || header.contains("mother") || header.contains("parent")) {
                if (!map.containsKey("parentName")) {
                    map.put("parentName", colIdx);
                }
            } else if (header.contains("phone") || header.contains("mobile") || header.contains("contact")) {
                map.put("phone", colIdx);
            }
        }
        return map;
    }

    private String getSafeCellValue(Row row, Integer colIdx) {
        if (colIdx == null || colIdx < 0)
            return "";
        Cell cell = row.getCell(colIdx);
        if (cell == null)
            return "";
        DataFormatter formatter = new DataFormatter();
        return formatter.formatCellValue(cell);
    }

    private String getCellValue(Cell cell) {
        if (cell == null)
            return "";
        DataFormatter formatter = new DataFormatter();
        return formatter.formatCellValue(cell);
    }
}
