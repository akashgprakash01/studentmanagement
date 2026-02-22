<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
String url = "jdbc:mysql://localhost:3306/student_details_db";
String user = "root";
String pass = "gnanasriR@2005#";

Class.forName("com.mysql.cj.jdbc.Driver");
Connection conn = DriverManager.getConnection(url,user,pass);
Statement stmt = conn.createStatement();


// ---------------- DELETE ----------------
if(request.getParameter("deleteId") != null){

    int id = Integer.parseInt(request.getParameter("deleteId"));

    PreparedStatement ps = conn.prepareStatement(
        "DELETE FROM students WHERE id=?"
    );

    ps.setInt(1, id);
    ps.executeUpdate();

    response.sendRedirect(request.getRequestURI());
    return;
}


if(request.getParameter("updateId") != null){

    int id = Integer.parseInt(request.getParameter("updateId"));

    PreparedStatement ps = conn.prepareStatement(
        "UPDATE students SET name=?, email=?, course=?, gpa=? WHERE id=?"
    );

    ps.setString(1, request.getParameter("name"));
    ps.setString(2, request.getParameter("email"));
    ps.setString(3, request.getParameter("course"));
    ps.setDouble(4, Double.parseDouble(request.getParameter("gpa")));
    ps.setInt(5, id);

    ps.executeUpdate();
    response.sendRedirect("index.jsp");
    return;
}



// ---------------- ADD ----------------
if(request.getParameter("action")!=null && request.getParameter("action").equals("add")){
    String name = request.getParameter("name");
    String email = request.getParameter("email");
    String course = request.getParameter("course");
    double gpa = Double.parseDouble(request.getParameter("gpa"));

    PreparedStatement ps = conn.prepareStatement(
        "INSERT INTO students(name,email,course,gpa) VALUES(?,?,?,?)"
    );

    ps.setString(1, name);
    ps.setString(2, email);
    ps.setString(3, course);
    ps.setDouble(4, gpa);
    ps.executeUpdate();

    response.sendRedirect(request.getRequestURI());
    return;
}


// ---------------- FETCH ----------------
ResultSet rs = stmt.executeQuery("SELECT * FROM students");

%>

<!DOCTYPE html>
<html>
<head>
<title>Student Management</title>

<style>
body {
    font-family: 'Segoe UI';
    background: linear-gradient(135deg,#0b1d38,#1e2a47);
    color:white;
    padding:30px;
}
.container { width:95%; margin:auto; }

.add-form {
    background:#14233c;
    padding:15px;
    border-radius:10px;
    margin-bottom:30px;
}
input {
    padding:8px;
    margin:5px;
    border:none;
    border-radius:5px;
}
button {
    padding:8px 15px;
    border:none;
    border-radius:6px;
    cursor:pointer;
}
.update { background:#2196F3; color:white; }
.delete { background:#f44336; color:white; }
.add { background:#4CAF50; color:white; }

.cards {
    display:grid;
    grid-template-columns: repeat(auto-fill, minmax(250px,1fr));
    gap:20px;
}
.card {
    background:#1e2a47;
    padding:15px;
    border-radius:10px;
}
</style>
</head>

<body>

<div class="container">

<h2>Student Management</h2>

<!-- ADD FORM -->
<form method="post" class="add-form">
    <input type="hidden" name="action" value="add">
    <input type="text" name="name" placeholder="Name" required>
    <input type="email" name="email" placeholder="Email" required>
    <input type="text" name="course" placeholder="Course" required>
    <input type="number" step="0.01" name="gpa" placeholder="GPA" required>
    <button class="add" type="submit">Add Student</button>
</form>


<div class="cards">

<%
while(rs.next()){
%>

<div class="card">

<!-- UPDATE FORM -->
<form method="post">

<input type="hidden" name="updateId" value="<%=rs.getInt("id")%>">

<h3>ID: <%=rs.getInt("id")%></h3>

<input type="text" name="name" value="<%=rs.getString("name")%>" required>
<input type="email" name="email" value="<%=rs.getString("email")%>" required>
<input type="text" name="course" value="<%=rs.getString("course")%>" required>
<input type="number" step="0.01" name="gpa" value="<%=rs.getDouble("gpa")%>" required>

<br><br>

<button class="update" type="submit">Update</button>

</form>

<br>

<!-- DELETE FORM -->
<form method="post">

<input type="hidden" name="deleteId" value="<%=rs.getInt("id")%>">

<button class="delete" type="submit"
onclick="return confirm('Delete this student?')">
Delete
</button>

</form>

</div>

<%
}
%>

</div>

</div>

</body>
</html>

<%
conn.close();
%>
