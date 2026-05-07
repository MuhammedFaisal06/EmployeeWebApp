package com.servlet;

import com.dao.EmployeeDAO;
import com.model.Employee;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Date;

@WebServlet("/AddEmployee")
public class AddEmployeeServlet extends HttpServlet {

    private final EmployeeDAO dao = new EmployeeDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        try {
            int    empno    = Integer.parseInt(req.getParameter("empno").trim());
            String empName  = req.getParameter("empName").trim();
            Date   doj      = Date.valueOf(req.getParameter("doj"));
            String gender   = req.getParameter("gender");
            double bsalary  = Double.parseDouble(req.getParameter("bsalary").trim());

            Employee emp = new Employee(empno, empName, doj, gender, bsalary);
            boolean success = dao.addEmployee(emp);

            if (success) {
                req.getSession().setAttribute("msg", "Employee added successfully!");
                req.getSession().setAttribute("msgType", "success");
            } else {
                req.getSession().setAttribute("msg", "Failed to add employee. Employee number may already exist.");
                req.getSession().setAttribute("msgType", "error");
            }
        } catch (Exception e) {
            req.getSession().setAttribute("msg", "Error: " + e.getMessage());
            req.getSession().setAttribute("msgType", "error");
        }

        res.sendRedirect("empadd.jsp");
    }
}
