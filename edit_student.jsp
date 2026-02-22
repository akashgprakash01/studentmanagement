<html>
<head>
<title>Student Management</title>
<link rel="stylesheet" 
      href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="form-card">
<%@ page import="com.school.model.Student" %>

<%
Student s = (Student) request.getAttribute("student");
%>

<h2>Edit Student</h2>

<form action="${pageContext.request.contextPath}/UpdateStudentServlet" method="post">

    <input type="hidden" name="id" value="<%= s.getId() %>">

    Name: <input type="text" name="name" value="<%= s.getName() %>"><br><br>

    Email: <input type="text" name="email" value="<%= s.getEmail() %>"><br><br>

    Course: <input type="text" name="course" value="<%= s.getCourse() %>"><br><br>

    GPA: <input type="text" name="gpa" value="<%= s.getGpa() %>"><br><br>

    <input type="submit" value="Update Student">

</form>
</div>
</body>
</html>
