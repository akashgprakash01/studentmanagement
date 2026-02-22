package com.school.servlet;

import java.io.IOException;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import com.school.dao.*;
import com.school.model.Student;

@WebServlet("/UpdateStudentServlet")
public class UpdateStudentServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));

        StudentDAO dao = new StudentDAOImpl();
        Student student = dao.getStudentById(id);

        request.setAttribute("student", student);
        request.getRequestDispatcher("view/edit_student.jsp")
                .forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String course = request.getParameter("course");
        double gpa = Double.parseDouble(request.getParameter("gpa"));

        Student student = new Student(id, name, email, course, (float) gpa);

        StudentDAO dao = new StudentDAOImpl();
        dao.updateStudent(student);

        response.sendRedirect(request.getContextPath() + "/ViewStudentServlet");
    }
}
