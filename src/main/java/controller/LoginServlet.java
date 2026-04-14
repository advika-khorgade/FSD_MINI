package controller;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.*;
import java.sql.*;
import dao.DBConnection;

public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws IOException {

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM users WHERE username=? AND password=?");

            ps.setString(1, req.getParameter("username"));
            ps.setString(2, req.getParameter("password"));

            ResultSet rs = ps.executeQuery();

            if(rs.next()){
                req.getSession().setAttribute("user", req.getParameter("username"));
                res.sendRedirect("jsp/dashboard.jsp");
            } else {
                res.getWriter().println("Invalid Login");
            }

        } catch(Exception e){
            e.printStackTrace();
        }
    }
}