package com.example;

import com.example.entity.Student;
import com.example.repository.IStudentRepo;
import org.springframework.boot.CommandLineRunner;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.annotation.Bean;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;

@SpringBootApplication
public class BootApplication {

    public static void main(String[] args) {
        SpringApplication.run(BootApplication.class, args);
    }
    @Bean
    public CommandLineRunner commandLineRunner(IStudentRepo studentRepo) {
        return args -> {
            Pageable pageable = PageRequest.of(0, 10);
           Page<Student> page = studentRepo.findAll(pageable);
        };
    }
}
