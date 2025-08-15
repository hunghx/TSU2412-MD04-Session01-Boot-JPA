package com.example.repository;

import com.example.entity.Question;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;

public interface QuestionRepository extends JpaRepository<Question,Long> {

//    Optional<Question> findById(Long aLong);
    List<Question> findAllByExam_Id(Long id);
}
