package com.servlet;
import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class LoginServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
    throws IOException, ServletException {

        String user = req.getParameter("username");
        String pass = req.getParameter("password");

        if(user.equals("admin") && pass.equals("1234")) {
            HttpSession session = req.getSession();
            session.setAttribute("user", user);
            res.sendRedirect("dashboard.jsp");
        } else {
            res.sendRedirect("login.jsp?msg=Invalid Login");
        }
    }
}