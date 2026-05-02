package com.example.studentcourse.component;

import com.example.studentcourse.entity.Course;
import com.example.studentcourse.entity.Student;
import com.example.studentcourse.repository.CourseRepository;
import com.example.studentcourse.repository.StudentRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

@Component
public class DataInitializer implements CommandLineRunner {

    private final CourseRepository courseRepository;
    private final StudentRepository studentRepository;

    @Autowired
    public DataInitializer(CourseRepository courseRepository, StudentRepository studentRepository) {
        this.courseRepository = courseRepository;
        this.studentRepository = studentRepository;
    }

    @Override
    public void run(String... args) throws Exception {
        if (courseRepository.count() == 0) {
            for (int i = 1; i <= 10; i++) {
                Course course = new Course("Course " + i, "Description for Course " + i);
                courseRepository.save(course);
            }
        }

        if (studentRepository.count() == 0) {
            long courseCount = courseRepository.count();
            for (int i = 1; i <= 10; i++) {
                Course course = courseRepository.findById((long) ((i % courseCount) + 1)).orElse(null);
                Student student = new Student("Student " + i, "student" + i + "@example.com", course);
                studentRepository.save(student);
            }
        }
    }
}
