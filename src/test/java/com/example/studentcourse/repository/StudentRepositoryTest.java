package com.example.studentcourse.repository;

import com.example.studentcourse.entity.Course;
import com.example.studentcourse.entity.Student;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.orm.jpa.DataJpaTest;

import java.util.List;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

@DataJpaTest
class StudentRepositoryTest {

    @Autowired
    private StudentRepository studentRepository;

    @Autowired
    private CourseRepository courseRepository;

    @Test
    void testFindAllStudentsWithCourses() {
        Course course = new Course("Python", "Python Course");
        courseRepository.save(course);

        Student student = new Student("Alice", "alice@example.com", course);
        studentRepository.save(student);

        List<Student> students = studentRepository.findAllStudentsWithCourses();

        assertEquals(1, students.size());
        assertEquals("Alice", students.get(0).getName());
        assertEquals("Python", students.get(0).getCourse().getName());
    }
}
