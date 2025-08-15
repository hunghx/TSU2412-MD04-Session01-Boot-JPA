package com.example.controller;

import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class HomeController {
    @GetMapping("/home")
    public String home(
            @RequestParam int page,
            @RequestParam int size,
            Model model){
        model.addAttribute("title","Home");
        model.addAttribute("message","Hello World");

        // bài toán phân trang : pageNumber và size
        // Pageable : dùng để biểu diễn pageNumber và size trong JPA
        Pageable pageable = PageRequest.of(page, size);
        return "home";
    }
}
