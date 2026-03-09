package com.school.backend;

import org.apache.poi.ss.usermodel.*;
import java.io.FileInputStream;

public class PrintExcel {
    public static void main(String[] args) throws Exception {
        String[] files = {
                "d:/misc/Java/Student Management System/Excels/Fees Record 2025-26 (4) (2).xlsx",
                "d:/misc/Java/Student Management System/Excels/Non Payment 2025-26.xlsx"
        };
        for (String path : files) {
            System.out.println("Reading " + path);
            try (FileInputStream fis = new FileInputStream(path);
                    Workbook workbook = WorkbookFactory.create(fis)) {
                Sheet sheet = workbook.getSheetAt(0);
                Row headerRow = sheet.getRow(0);
                if (headerRow != null) {
                    for (Cell cell : headerRow) {
                        System.out.println(" - " + cell.toString());
                    }
                }
                Row firstData = sheet.getRow(1);
                if (firstData != null) {
                    System.out.println(" First data row:");
                    for (Cell cell : firstData) {
                        System.out.println("  - " + cell.toString());
                    }
                }
            } catch (Exception e) {
                System.out.println("Error: " + e.getMessage());
            }
        }
    }
}
