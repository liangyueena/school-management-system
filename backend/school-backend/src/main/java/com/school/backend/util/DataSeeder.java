package com.school.backend.util;

import com.school.backend.entity.Parent;
import com.school.backend.entity.User;
import com.school.backend.enums.Role;
import com.school.backend.repository.ParentRepository;
import com.school.backend.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.CommandLineRunner;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Component;

@Component
public class DataSeeder implements CommandLineRunner {

    @Autowired
    UserRepository userRepository;

    @Autowired
    ParentRepository parentRepository;

    @Autowired
    PasswordEncoder passwordEncoder;

    @Autowired
    com.school.backend.service.DataMigrationService dataMigrationService;

    @Autowired
    com.school.backend.repository.StudentRepository studentRepository;

    @Override
    public void run(String... args) throws Exception {
        // Only run Excel import if no students exist (prevents duplicates on restart)
        if (studentRepository.count() == 0) {
            try {
                java.io.File file = new java.io.File(
                        "d:/misc/Java/Student Management System/St. james Convent School Student details.xlsx");
                if (file.exists()) {
                    System.out.println("Starting direct data migration from known Excel file...");
                    String result = dataMigrationService.processExcelData(new java.io.FileInputStream(file));
                    System.out.println("Migration Result: " + result);
                }
            } catch (Exception e) {
                System.err.println("Migration on startup failed: " + e.getMessage());
            }
        } else {
            System.out.println(
                    "Students already exist in database (" + studentRepository.count() + "). Skipping Excel import.");
        }
        // Create or Update Admin to ensure password is known
        User admin = userRepository.findByUsername("admin").orElse(new User());
        admin.setUsername("admin");
        admin.setPassword(passwordEncoder.encode("admin123"));
        admin.setRole(Role.ADMIN);
        userRepository.save(admin);
        System.out.println("Admin user updated/created: admin / admin123");

        // Create Teacher
        if (userRepository.findByUsername("T001").isEmpty()) {
            User teacher = new User();
            teacher.setUsername("T001");
            teacher.setPassword(passwordEncoder.encode("teacher123"));
            teacher.setRole(Role.TEACHER);
            userRepository.save(teacher);
            System.out.println("Teacher user created: T001 / teacher123");
        }

        // Create Parent 1 (Demo)
        User parentUser1 = userRepository.findByUsername("P001").orElse(null);
        if (parentUser1 == null) {
            parentUser1 = new User();
            parentUser1.setUsername("P001");
            parentUser1.setPassword(passwordEncoder.encode("parent123"));
            parentUser1.setRole(Role.PARENT);
            parentUser1 = userRepository.save(parentUser1);
            System.out.println("Parent User P001 created.");
        }

        if (parentRepository.findByPhone("9999999999").isEmpty()) {
            Parent parent = new Parent();
            parent.setUser(parentUser1);
            parent.setName("Demo Parent");
            parent.setPhone("9999999999");
            parent.setAddress("123 Street");
            parentRepository.save(parent);
            System.out.println("Parent Profile for P001 created (Phone: 9999999999)");
        }

        // Create Parent 2 (User's Number)
        User parentUser2 = userRepository.findByUsername("P002").orElse(null);
        if (parentUser2 == null) {
            parentUser2 = new User();
            parentUser2.setUsername("P002");
            parentUser2.setPassword(passwordEncoder.encode("parent123"));
            parentUser2.setRole(Role.PARENT);
            parentUser2 = userRepository.save(parentUser2);
            System.out.println("Parent User P002 created.");
        }

        if (parentRepository.findByPhone("9910157611").isEmpty()) {
            Parent parent = new Parent();
            parent.setUser(parentUser2);
            parent.setName("Test Parent");
            parent.setPhone("9910157611");
            parent.setAddress("456 Avenue");
            parentRepository.save(parent);
            System.out.println("Parent Profile for P002 created (Phone: 9910157611)");
        }
    }
}
