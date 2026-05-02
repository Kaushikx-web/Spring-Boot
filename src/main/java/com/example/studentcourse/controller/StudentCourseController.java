package com.example.studentcourse.controller;

import com.example.studentcourse.entity.Course;
import com.example.studentcourse.entity.Student;
import com.example.studentcourse.service.CourseService;
import com.example.studentcourse.service.StudentService;
import jakarta.validation.Valid;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Controller
@RequestMapping("/")
public class StudentCourseController {

    private final StudentService studentService;
    private final CourseService courseService;

    @Autowired
    public StudentCourseController(StudentService studentService, CourseService courseService) {
        this.studentService = studentService;
        this.courseService = courseService;
    }

    @GetMapping({"/", "/list"})
    public String listStudents(Model model) {
        List<Student> students = studentService.getAllStudents();
        model.addAttribute("students", students);
        return "list";
    }

    @GetMapping("/add")
    public String showAddForm(Model model) {
        model.addAttribute("student", new Student());
        model.addAttribute("courses", courseService.getAllCourses());
        return "add";
    }

    @PostMapping("/add")
    public String addStudent(@Valid @ModelAttribute("student") Student student, BindingResult result, Model model) {
        if (result.hasErrors()) {
            model.addAttribute("courses", courseService.getAllCourses());
            return "add";
        }
        try {
            studentService.saveStudent(student);
        } catch (DataIntegrityViolationException e) {
            model.addAttribute("errorMessage", "Error: A student with this email might already exist or data integrity is violated.");
            model.addAttribute("courses", courseService.getAllCourses());
            return "add";
        }
        return "redirect:/list";
    }

    @GetMapping("/edit/{id}")
    public String showUpdateForm(@PathVariable("id") Long id, Model model) {
        Student student = studentService.getStudentById(id);
        if (student == null) {
            return "redirect:/list";
        }
        model.addAttribute("student", student);
        model.addAttribute("courses", courseService.getAllCourses());
        return "update";
    }

    @PostMapping("/update/{id}")
    public String updateStudent(@PathVariable("id") Long id, @Valid @ModelAttribute("student") Student student, BindingResult result, Model model) {
        if (result.hasErrors()) {
            student.setId(id);
            model.addAttribute("courses", courseService.getAllCourses());
            return "update";
        }
        try {
            Student existingStudent = studentService.getStudentById(id);
            if(existingStudent != null) {
                existingStudent.setName(student.getName());
                existingStudent.setEmail(student.getEmail());
                existingStudent.setCourse(student.getCourse());
                studentService.saveStudent(existingStudent);
            }
        } catch (DataIntegrityViolationException e) {
            model.addAttribute("errorMessage", "Error: A student with this email might already exist or data integrity is violated.");
            model.addAttribute("courses", courseService.getAllCourses());
            return "update";
        }
        return "redirect:/list";
    }
}
