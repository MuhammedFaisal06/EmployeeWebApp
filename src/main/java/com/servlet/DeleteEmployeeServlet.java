package com.servlet;

import com.dao.EmployeeDAO;
import com.model.Employee;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import java.io.IOException;

@WebServlet("/DeleteEmployee")
public class DeleteEmployeeServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private EmployeeDAO dao = new EmployeeDAO();

    // SEARCH EMPLOYEE
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        try {

            String empnoStr = req.getParameter("empno");

            // FIRST TIME PAGE LOAD
            if (empnoStr == null || empnoStr.trim().isEmpty()) {

                RequestDispatcher rd =
                        req.getRequestDispatcher("empdelete.jsp");

                rd.forward(req, res);
                return;
            }

            int empno = Integer.parseInt(empnoStr);

            // SEARCH EMPLOYEE
            Employee emp = dao.searchEmployee(empno);

            if (emp != null) {

                req.setAttribute("employee", emp);

            } else {

                req.setAttribute("searchError",
                        "Employee not found!");
            }

            RequestDispatcher rd =
                    req.getRequestDispatcher("empdelete.jsp");

            rd.forward(req, res);

        } catch (Exception e) {

            e.printStackTrace();

            req.setAttribute("searchError",
                    "Invalid Employee Number!");

            RequestDispatcher rd =
                    req.getRequestDispatcher("empdelete.jsp");

            rd.forward(req, res);
        }
    }

    // DELETE EMPLOYEE
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession();

        try {

            int empno =
                    Integer.parseInt(req.getParameter("empno"));

            boolean success =
                    dao.deleteEmployee(empno);

            if (success) {

                session.setAttribute("msg",
                        "Employee deleted successfully!");

                session.setAttribute("msgType",
                        "success");

            } else {

                session.setAttribute("msg",
                        "Employee not found!");

                session.setAttribute("msgType",
                        "error");
            }

        } catch (Exception e) {

            e.printStackTrace();

            session.setAttribute("msg",
                    "Error while deleting employee!");

            session.setAttribute("msgType",
                    "error");
        }

        res.sendRedirect("DeleteEmployee");
    }
}