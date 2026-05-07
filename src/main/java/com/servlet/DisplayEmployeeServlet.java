package com.servlet;

import com.dao.EmployeeDAO;
import com.model.Employee;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/DisplayEmployeeServlet")
public class DisplayEmployeeServlet extends HttpServlet {

    private final EmployeeDAO dao = new EmployeeDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String empnoStr = request.getParameter("empno");

        try {
            if (empnoStr != null && !empnoStr.isEmpty()) {

                int empno = Integer.parseInt(empnoStr);

                Employee emp = dao.getEmployeeById(empno);

                if (emp != null) {
                    request.setAttribute("employees", java.util.Arrays.asList(emp)); // IMPORTANT
                } else {
                    request.setAttribute("employees", new java.util.ArrayList<>());
                    request.setAttribute("searchError", "Employee not found");
                }

            } else {
                // Show all employees
                List<Employee> list = dao.getAllEmployees();
                request.setAttribute("employees", list);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        request.getRequestDispatcher("empdisplay.jsp").forward(request, response);
    }
}