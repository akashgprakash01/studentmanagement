package com.school.servlet;

import java.io.IOException;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import com.school.dao.*;

@WebServlet("/DeleteStudentServlet")
public class DeleteStudentServlet extends HttpServlet {

    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
	        throws ServletException, IOException {

	    String idParam = request.getParameter("id");

	    if(idParam != null && !idParam.isEmpty()) {

	        int id = Integer.parseInt(idParam);

	        StudentDAO dao = new StudentDAOImpl();
	        dao.deleteStudent(id);
	    }

	    response.sendRedirect(request.getContextPath() + "/ViewStudentServlet");
	}
}
