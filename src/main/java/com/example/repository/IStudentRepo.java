package com.example.repository;

import com.example.entity.Student;
import jakarta.transaction.Transactional;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;

import java.util.List;
import java.util.Optional;

public interface IStudentRepo extends JpaRepository<Student, Long> {

    // Kiểm tra tồn tại theo email;
    // c1 : đặt tên theo quy tắc
    boolean existsByEmail(String email);
    Optional<Student> findByEmail(String email);
    // c2 : @Query
    @Query("SELECT S from Student S where S.firstName like concat('%',:name,'%') ") // JPQL : giống HQL
    List<Student> searchStudentsByName(String name);
    @Query("SELECT S from Student S where S.firstName like concat('%',:name,'%') ") // JPQL : giống HQL
    Page<Student> searchStudentsPageByName(String name, Pageable pageable);

    // Khi định nghĩa 1 method làm thay đổi database sử dụng thêm @Transactional và @Modify
    @Query("delete from Student where email = :email")
    @Transactional
    @Modifying
    void deleteByEmail(String email);
}
