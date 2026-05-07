package com.servlet;

import com.dao.EmployeeDAO;
import com.model.Employee;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Date;

@WebServlet("/UpdateEmployee")
public class UpdateEmployeeServlet extends HttpServlet {

    private final EmployeeDAO dao = new EmployeeDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        String empnoStr = req.getParameter("empno");
        if (empnoStr != null && !empnoStr.isEmpty()) {
            try {
                int empno = Integer.parseInt(empnoStr.trim());
                Employee emp = dao.getEmployeeById(empno);
                if (emp != null) {
                    req.setAttribute("employee", emp);
                } else {
                    req.setAttribute("searchError", "No employee found with Empno: " + empno);
                }
            } catch (NumberFormatException e) {
                req.setAttribute("searchError", "Invalid Employee Number.");
            }
        }
        req.getRequestDispatcher("empupdate.jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        try {
            int    empno   = Integer.parseInt(req.getParameter("empno").trim());
            String empName = req.getParameter("empName").trim();
            Date   doj     = Date.valueOf(req.getParameter("doj"));
            String gender  = req.getParameter("gender");
            double bsalary = Double.parseDouble(req.getParameter("bsalary").trim());

            Employee emp = new Employee(empno, empName, doj, gender, bsalary);
            boolean success = dao.updateEmployee(emp);

            if (success) {
                req.getSession().setAttribute("msg", "Employee updated successfully!");
                req.getSession().setAttribute("msgType", "success");
            } else {
                req.getSession().setAttribute("msg", "Update failed. Employee may not exist.");
                req.getSession().setAttribute("msgType", "error");
            }
        } catch (Exception e) {
            req.getSession().setAttribute("msg", "Error: " + e.getMessage());
            req.getSession().setAttribute("msgType", "error");
        }
        res.sendRedirect("empupdate.jsp");
    }
}
