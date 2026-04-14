package controller;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

import dao.DBConnection;

public class SubmitServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int score = 0;

        // User answer
        String userAnswer = request.getParameter("q1");

        // Get correct answer from session
        HttpSession session = request.getSession();
        String correctAnswer = (String) session.getAttribute("correctAnswer");
        String user = (String) session.getAttribute("user");

        // Compare answers
        if (userAnswer != null && userAnswer.equals(correctAnswer)) {
            score++;
        }

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO results(username, score) VALUES (?, ?)"
            );

            ps.setString(1, user);
            ps.setInt(2, score);

            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        out.println("<h2>Your Score: " + score + "/1</h2>");
    }
}