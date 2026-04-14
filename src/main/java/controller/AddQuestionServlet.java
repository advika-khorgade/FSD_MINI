package controller;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

import dao.DBConnection;

public class AddQuestionServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO questions(question, option1, option2, option3, option4, answer) VALUES (?, ?, ?, ?, ?, ?)"
            );

            ps.setString(1, request.getParameter("question"));
            ps.setString(2, request.getParameter("o1"));
            ps.setString(3, request.getParameter("o2"));
            ps.setString(4, request.getParameter("o3"));
            ps.setString(5, request.getParameter("o4"));
            ps.setString(6, request.getParameter("ans"));

            ps.executeUpdate();

            response.getWriter().println("Question Added!");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}