package controller;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class SaveReviewServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        StringBuilder sb = new StringBuilder();
        BufferedReader reader = request.getReader();

        String line;
        while ((line = reader.readLine()) != null) {
            sb.append(line);
        }

        String data = sb.toString();

        System.out.println("DATA RECEIVED: " + data);

        request.getSession().setAttribute("reviewData", data);

        response.setContentType("text/plain");
        response.getWriter().write("success");
    }
}