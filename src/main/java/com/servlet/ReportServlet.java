package com.servlet;

import com.dao.EmployeeDAO;
import com.model.Employee;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/ReportResult")
public class ReportServlet extends HttpServlet {

    private final EmployeeDAO dao = new EmployeeDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String reportType = req.getParameter("reportType");
        String param      = req.getParameter("param");
        List<Employee> results = null;
        String reportTitle = "";

        try {
            switch (reportType) {
                case "byLetter":
                    results = dao.getEmployeesByNameLetter(param);
                    reportTitle = "Employees whose name starts with '" + param.toUpperCase() + "'";
                    break;

                case "byYears":
                    int years = Integer.parseInt(param.trim());
                    results = dao.getEmployeesByYearsOfService(years);
                    reportTitle = "Employees with " + years + " or more years of service";
                    break;

                case "bySalary":
                    double salary = Double.parseDouble(param.trim());
                    results = dao.getEmployeesAboveSalary(salary);
                    reportTitle = "Employees earning more than ₹" + String.format("%,.2f", salary);
                    break;

                default:
                    req.setAttribute("reportError", "Unknown report type.");
                    req.getRequestDispatcher("report_form.jsp").forward(req, res);
                    return;
            }
        } catch (NumberFormatException e) {
            req.setAttribute("reportError", "Invalid parameter value: " + e.getMessage());
            req.getRequestDispatcher("report_form.jsp").forward(req, res);
            return;
        }

        req.setAttribute("results", results);
        req.setAttribute("reportTitle", reportTitle);
        req.setAttribute("reportType", reportType);
        req.setAttribute("param", param);
        req.getRequestDispatcher("report_result.jsp").forward(req, res);
    }
}
