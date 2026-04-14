package controller;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.*;
import java.sql.*;
import dao.DBConnection;

public class RegisterServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws IOException {

        String username = req.getParameter("username");
        String password = req.getParameter("password");

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO users(username, password) VALUES (?,?)");

            ps.setString(1, username);
            ps.setString(2, password);

            ps.executeUpdate();

            // Redirect to SAME login page
            res.sendRedirect("index.jsp");

        } catch(Exception e){
            e.printStackTrace();
        }
    }
}