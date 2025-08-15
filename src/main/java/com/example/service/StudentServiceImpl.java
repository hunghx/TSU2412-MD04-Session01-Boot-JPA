package com.example.service;

import com.example.entity.Student;
import com.example.repository.IStudentRepo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;

@Service
public class StudentServiceImpl implements IStudentService{
    @Autowired
    private IStudentRepo studentRepo;
    @Override
    public Page<Student> findAllPage(Pageable pageable) {
        return studentRepo.findAll(pageable);
    }
}
