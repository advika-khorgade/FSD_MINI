package controller;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.*;
import java.sql.*;
import dao.DBConnection;

public class QuestionServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws IOException {

        String subject = req.getParameter("subject");

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM questions WHERE subject=?");

            ps.setString(1, subject);

            ResultSet rs = ps.executeQuery();

            StringBuilder data = new StringBuilder();

            while(rs.next()){
                data.append(rs.getString("question")).append("|")
                    .append(rs.getString("option1")).append("|")
                    .append(rs.getString("option2")).append("|")
                    .append(rs.getString("option3")).append("|")
                    .append(rs.getString("option4")).append("|")
                    .append(rs.getString("answer")).append(";");
            }

            res.getWriter().write(data.toString());

        } catch(Exception e){
            e.printStackTrace();
        }
    }
}