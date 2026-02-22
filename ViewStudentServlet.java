package com.school.servlet;

import java.io.IOException;
import java.util.List;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import com.school.dao.*;
import com.school.model.Student;

@WebServlet("/ViewStudentServlet")
public class ViewStudentServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        StudentDAO dao = new StudentDAOImpl();
        List<Student> list = dao.getAllStudents();

        request.setAttribute("studentList", list);
        RequestDispatcher rd = request.getRequestDispatcher("view/view_student.jsp");
        rd.forward(request, response);
    }
}
