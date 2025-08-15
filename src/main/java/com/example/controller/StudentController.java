package com.example.controller;

import com.example.service.IStudentService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
@RequestMapping("/students")
public class StudentController {
    @Autowired
    private IStudentService studentService;
    @GetMapping
    public String studentsPage(
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "4") int size,
            Model model
    ){
        Pageable pageable = PageRequest.of(page, size);
        model.addAttribute("page", studentService.findAllPage(pageable));
        return "list-student";
    }

    @GetMapping("/new")
    public String newStudent(){
        return "add-student";
    }

    @GetMapping("/edit")
    public String editStudent(){
        return "edit-student";
    }
}
