package controller;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;
import dao.DBConnection;

public class SaveResultServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            String username = (String) request.getSession().getAttribute("user");
            String scoreStr = request.getParameter("score");
            String subject = request.getParameter("subject");

            if(subject == null || subject.equals("")){
                subject = "general";
            }

            int score = Integer.parseInt(scoreStr);

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO results(username, subject, score) VALUES(?,?,?)"
            );

            ps.setString(1, username);
            ps.setString(2, subject);
            ps.setInt(3, score);

            ps.executeUpdate();

        } catch(Exception e){
            e.printStackTrace();
        }
    }
}