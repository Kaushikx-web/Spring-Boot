# Student and Course Management System
Spring Boot Application — Students & Courses Catalogue

**Component** | **Technology / Detail**
--- | ---
**Domain Entities** | Student « Course (Many-to-One relationship)
**Core Framework** | Spring Boot 3.2 · Spring MVC · Spring Data JPA
**Database** | H2 In-Memory — schema rebuilt at startup; 10 rows seeded per table
**Presentation Layer**| JSP templates · JSTL · Spring Form Tag Library
**Automated Tests** | JUnit 5 · Mockito
**Build Tool** | Apache Maven — WAR packaging

---

## 1. Entity Relationship Design

Two database-backed objects form the structural backbone of this application. The **Course** model captures details about a subject, while the **Student** model holds student details and carries a mandatory reference back to a specific course. The cardinality between them is **One-to-Many**: one course may have many students enrolled, but a single student is mapped to only one course.

This structure is implemented via JPA annotations:
*   The `Course` entity holds a `@OneToMany(mappedBy = "course", cascade = CascadeType.ALL, fetch = FetchType.LAZY)` relation pointing to the `students` list.
*   The `Student` entity maintains the owning side with a `@ManyToOne(fetch = FetchType.LAZY)` mapping and a `@JoinColumn(name = "course_id")`.

---

## 2. Implementation Details

### 2.1 Read — Displaying the Student Catalog

To display the catalogue, a custom query is used to avoid the classic N+1 query problem. The `StudentRepository` utilizes a custom `@Query("SELECT s FROM Student s INNER JOIN FETCH s.course")`. This instructs Hibernate to pull all students and their corresponding courses in a single, highly efficient SQL `INNER JOIN` statement.

The results are passed from the Controller directly to the `list.jsp` View Layer, which iterates through the collection using the `<c:forEach>` JSTL tag.

![Student List Dashboard](C:/Users/kk/.gemini/antigravity/brain/4d1ddc75-9fab-49fa-95ae-8ba917a71d95/list_screenshot_1777718695369.png)

```java
// StudentRepository.java
@Query("SELECT s FROM Student s INNER JOIN FETCH s.course")
List<Student> findAllStudentsWithCourses();

// StudentCourseController.java (Read Operation)
@GetMapping({"/", "/list"})
public String listStudents(Model model) {
    List<Student> students = studentService.getAllStudents();
    model.addAttribute("students", students);
    return "list";
}
```

### 2.2 Create — Accepting and Persisting a New Record

Dedicated input screens (`add.jsp`) collect user data via HTML forms submitted over HTTP POST. The controller intercepts these submissions, mapping the raw form parameters onto a `Student` object using Spring’s `@ModelAttribute` alongside `@Valid` for Jakarta Bean Validation.

![Add Student Form Screenshot](C:/Users/kk/.gemini/antigravity/brain/4d1ddc75-9fab-49fa-95ae-8ba917a71d95/add_screenshot_1777718717534.png)

```java
// StudentCourseController.java (Create Operation)
@PostMapping("/add")
public String addStudent(@Valid @ModelAttribute("student") Student student, BindingResult result, Model model) {
    if (result.hasErrors()) {
        model.addAttribute("courses", courseService.getAllCourses());
        return "add";
    }
    try {
        studentService.saveStudent(student);
    } catch (DataIntegrityViolationException e) {
        model.addAttribute("errorMessage", "Error: A student with this email might already exist.");
        model.addAttribute("courses", courseService.getAllCourses());
        return "add";
    }
    return "redirect:/list";
}
```

### 2.3 Update — Modifying Existing Data

When the user selects a student to edit, the `/edit/{id}` GET request loads the existing entity from the database and binds it to the view. Submitting the updated form sends a POST request back, which safely persists the modifications via `studentService.saveStudent()`.

![Update Student Form Screenshot](C:/Users/kk/.gemini/antigravity/brain/4d1ddc75-9fab-49fa-95ae-8ba917a71d95/update_screenshot_1777718744951.png)

```java
// StudentCourseController.java (Update Operation)
@PostMapping("/update/{id}")
public String updateStudent(@PathVariable("id") Long id, @Valid @ModelAttribute("student") Student student, BindingResult result, Model model) {
    if (result.hasErrors()) {
        student.setId(id);
        model.addAttribute("courses", courseService.getAllCourses());
        return "update";
    }
    // Update logic...
    return "redirect:/list";
}
```

---

## 3. Technical Challenges & Resolutions

| Challenge | Resolution |
| :--- | :--- |
| **Data Integrity and Duplicate Emails** <br> The system would crash internally and throw an unhandled HTTP 500 server error if a user attempted to submit a student with an email address that already existed in the database (Unique Constraint Violation). | **DataIntegrityViolationException Handling** <br> I wrapped the service call (`studentService.saveStudent()`) in a standard `try-catch` block within the Controller. If this specific Spring DAO exception is caught, a user-friendly error message is generated and injected into the Model. The user is then safely redirected back to the form page with the error visible, preventing any application crashes. |
| **The N+1 Query Problem** <br> When rendering the HTML table of all students, calling `student.getCourse().getName()` in the JSP triggered an individual SQL query to the database for *every single student*, drastically increasing page load time and database load. | **Inner Join Fetch Mapping** <br> I addressed this at the Repository layer by writing a custom HQL/JPQL statement (`SELECT s FROM Student s INNER JOIN FETCH s.course`). The `JOIN FETCH` directive forces Hibernate to eagerly retrieve the associated Course data alongside the Students in exactly one SQL query, eliminating the N+1 issue. |

---

## 4. Github URL

The complete source code for this assignment is available here:
**[https://github.com/YourUsername/student-course-management]** *(Please replace this placeholder with your actual Github Repository link once you have pushed the code).*
