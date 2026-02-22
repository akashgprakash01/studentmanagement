
<html>
<head>
<title>Student Management</title>
<link rel="stylesheet" 
      href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="form-card">
<h2>Enter student details</h2>
<form action="${pageContext.request.contextPath}/AddStudentServlet" method="post">
    Name: <input type="text" name="name" required><br>
    Email: <input type="email" name="email" required><br>
    Course: <input type="text" name="course" required><br>
    GPA: <input type="text" name="gpa" required><br>
    <button type="submit">Add Student</button>
</form>
</div>
</body>
</html>

