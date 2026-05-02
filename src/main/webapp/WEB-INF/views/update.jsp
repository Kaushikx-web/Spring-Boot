<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Update Student - Student & Course Management</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f0f2f5;
            color: #333;
        }

        /* ---- Header ---- */
        header {
            background: linear-gradient(135deg, #1a237e, #283593);
            color: white;
            padding: 18px 40px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            box-shadow: 0 2px 8px rgba(0,0,0,0.3);
        }

        header h1 {
            font-size: 1.6rem;
            letter-spacing: 1px;
        }

        header a {
            color: white;
            text-decoration: none;
            font-size: 0.9rem;
            opacity: 0.85;
        }

        header a:hover {
            opacity: 1;
            text-decoration: underline;
        }

        /* ---- Main Container ---- */
        .container {
            max-width: 560px;
            margin: 60px auto;
            padding: 0 20px;
        }

        /* ---- Form Card ---- */
        .form-card {
            background: white;
            border-radius: 12px;
            box-shadow: 0 4px 16px rgba(0,0,0,0.1);
            overflow: hidden;
        }

        .form-header {
            background: linear-gradient(135deg, #1a237e, #283593);
            color: white;
            padding: 22px 30px;
        }

        .form-header h2 {
            font-size: 1.3rem;
        }

        .form-header p {
            font-size: 0.85rem;
            opacity: 0.75;
            margin-top: 4px;
        }

        .form-body {
            padding: 30px;
        }

        /* ---- Form Fields ---- */
        .form-group {
            margin-bottom: 22px;
        }

        .form-group label {
            display: block;
            font-weight: 600;
            font-size: 0.9rem;
            margin-bottom: 7px;
            color: #444;
        }

        .form-group input,
        .form-group select {
            width: 100%;
            padding: 11px 14px;
            border: 1.5px solid #c5cae9;
            border-radius: 7px;
            font-size: 0.95rem;
            color: #333;
            background: #fafafa;
            transition: border-color 0.2s, box-shadow 0.2s;
            outline: none;
        }

        .form-group input:focus,
        .form-group select:focus {
            border-color: #1a237e;
            box-shadow: 0 0 0 3px rgba(26,35,126,0.12);
            background: white;
        }
        
        .error { color: red; font-size: 12px; margin-top: 5px; display: block; }

        /* ---- Buttons ---- */
        .btn-row {
            display: flex;
            gap: 12px;
            margin-top: 28px;
        }

        .btn-submit {
            flex: 1;
            background: #ff8f00;
            color: white;
            padding: 12px;
            border: none;
            border-radius: 7px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: background 0.2s;
        }

        .btn-submit:hover {
            background: #e65100;
        }

        .btn-cancel {
            flex: 1;
            background: #eceff1;
            color: #546e7a;
            padding: 12px;
            border: none;
            border-radius: 7px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            text-align: center;
            text-decoration: none;
            transition: background 0.2s;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .btn-cancel:hover {
            background: #cfd8dc;
        }

        /* ---- Alert ---- */
        .alert {
            padding: 12px 18px;
            border-radius: 6px;
            margin-bottom: 20px;
            font-size: 0.92rem;
        }

        .alert-error {
            background: #ffebee;
            color: #c62828;
            border-left: 4px solid #ef5350;
        }

        /* ---- Footer ---- */
        footer {
            text-align: center;
            margin-top: 30px;
            color: #aaa;
            font-size: 0.85rem;
        }
    </style>
</head>
<body>

<header>
    <h1>🎓 Student & Course Management System</h1>
    <span>Spring Boot | JPA | H2</span>
</header>

<nav style="background:#283593;display:flex;gap:4px;padding:0 40px;">
    <a href="/list" style="color:rgba(255,255,255,0.8);text-decoration:none;padding:12px 20px;font-size:0.9rem;font-weight:600;border-bottom:3px solid transparent;">👥 Students</a>
</nav>

<div class="container">

    <c:if test="${not empty errorMessage}">
        <div class="alert alert-error">${errorMessage}</div>
    </c:if>

    <div class="form-card">
        <div class="form-header">
            <h2>Update Student</h2>
            <p>Modify the details below and submit.</p>
        </div>

        <div class="form-body">
            <form:form action="/update/${student.id}" method="post" modelAttribute="student">
                <form:hidden path="id" />
                
                <div class="form-group">
                    <label for="name">Name <span style="color:#e53935">*</span></label>
                    <form:input path="name" id="name" />
                    <form:errors path="name" cssClass="error" />
                </div>

                <div class="form-group">
                    <label for="email">Email <span style="color:#e53935">*</span></label>
                    <form:input path="email" id="email" />
                    <form:errors path="email" cssClass="error" />
                </div>

                <div class="form-group">
                    <label for="course">Course <span style="color:#e53935">*</span></label>
                    <form:select path="course.id" id="course">
                        <form:options items="${courses}" itemValue="id" itemLabel="name" />
                    </form:select>
                    <form:errors path="course" cssClass="error" />
                </div>

                <div class="btn-row">
                    <button type="submit" class="btn-submit">Update Student</button>
                    <a href="/list" class="btn-cancel">Cancel</a>
                </div>

            </form:form>
        </div>
    </div>

</div>

<footer>
    &copy; 2026 Student & Course Management System &mdash; Built with Spring Boot &amp; JSP
</footer>

</body>
</html>
