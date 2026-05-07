package com.servlet;

import com.dao.EmployeeDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/DeleteMultipleServlet")
public class DeleteMultipleServlet extends HttpServlet {

    private EmployeeDAO dao = new EmployeeDAO();

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String[] ids = request.getParameterValues("empIds");

        if (ids != null) {
            for (String id : ids) {
                dao.deleteEmployee(Integer.parseInt(id));
            }
        }

        response.sendRedirect("DisplayEmployeeServlet");
    }
}