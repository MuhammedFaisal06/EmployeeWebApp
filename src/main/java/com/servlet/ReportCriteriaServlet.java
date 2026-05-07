package com.servlet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/ReportCriteria")
public class ReportCriteriaServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String reportType = req.getParameter("reportType");
        String param      = req.getParameter("param");

        if (reportType == null || param == null || reportType.isEmpty() || param.isEmpty()) {
            req.getSession().setAttribute("reportError", "Please select a report type and provide a parameter.");
            res.sendRedirect("report_form.jsp");
            return;
        }

        res.sendRedirect("ReportResult?reportType=" + reportType + "&param=" + java.net.URLEncoder.encode(param, "UTF-8"));
    }
}
