<html>
<head>
<title>Student Management</title>
<link rel="stylesheet" 
      href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="card">
<%@ page import="java.util.*, com.school.model.Student" %>

<h2>Student List</h2>

<table border="1">
<tr>
    <th>ID</th>
    <th>Name</th>
    <th>Email</th>
    <th>Course</th>
    <th>GPA</th>
    <th colspan="2">Action</th>
    
</tr>
<%
List<Student> list = (List<Student>) request.getAttribute("studentList");

if(list != null && !list.isEmpty()){
    int count = 1;
    for(Student s : list){
%>
<tr>
    <td><%= count++ %></td>  <!-- Dynamic S.No -->
    <td><%= s.getName() %></td>
    <td><%= s.getEmail() %></td>
    <td><%= s.getCourse() %></td>
    <td><%= s.getGpa() %></td>
    <td>
    <a class="btn btn-info"
       href="${pageContext.request.contextPath}/UpdateStudentServlet?id=<%= s.getId() %>">
        Edit
    </a>

    <a class="btn btn-danger"
       onclick="return confirm('Are you sure?')"
       href="${pageContext.request.contextPath}/DeleteStudentServlet?id=<%= s.getId() %>">
        Delete
    </a>
</td>

  
    
</tr>
<%
    }
}
%>


</table>

<br>
<a class="btn btn-add"
href="${pageContext.request.contextPath}/view/add_student.jsp">Add student</a>

</div>
</body>
</html>
