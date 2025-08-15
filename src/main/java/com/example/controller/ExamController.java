package com.example.controller;

import com.example.entity.Answer;
import com.example.entity.Question;
import com.example.repository.AnswerRepository;
import com.example.repository.QuestionRepository;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Controller
@RequestMapping("/exam")
public class ExamController {
    @Autowired
    private QuestionRepository questionRepository;
    @Autowired
    private AnswerRepository answerRepository;
    // Session lưu tương tự SessionStorage
    @GetMapping("/test/{id}")
    public String test(@PathVariable Long id, Model model, HttpSession session) {
//        int count =0;

        // lấy danh sách câu hỏi của xem ko
        List<Question> questions = questionRepository.findAllByExam_Id(id);
        Question questionIndex = questions.get(0);
        model.addAttribute("questionIndex", questionIndex);
        session.setAttribute("count", 0);
        session.setAttribute("questions", questions);
//        session.setAttribute("examId",id );
        session.setAttribute("point", 0);
        return "test";
    }
    @PostMapping("/checkAnswer")
    public String checkAnswer(
            @RequestParam("answer") Long answerId,
            @SessionAttribute("point") Integer point,
            @SessionAttribute("count") Integer count,
            @SessionAttribute("questions") List<Question> questions
            , HttpSession session,Model model
    ){
        Answer  answer = answerRepository.findById(answerId).orElseThrow();
        if (answer.isCorrect()){
            // trả lời đung và cộng điểm
            point++;
            session.setAttribute("point", point);
        }
        count++;
        session.setAttribute("count", count);

        if (count==questions.size()){
            model.addAttribute("point", point);
            return "result";
        }

        return "redirect:/exam/nextQuestion";

    }

    @GetMapping("/nextQuestion")
    public String nextQuestion(@SessionAttribute("count") Integer count
            ,@SessionAttribute("questions") List<Question> questions, Model model){
        Question questionIndex = questions.get(count);
        model.addAttribute("questionIndex", questionIndex);
        return "test";
    }
}
