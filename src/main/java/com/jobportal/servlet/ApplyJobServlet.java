package com.jobportal.servlet;

import com.jobportal.util.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class ApplyJobServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int jobId = Integer.parseInt(request.getParameter("jobId"));
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String resume = request.getParameter("resume");

        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO applications(job_id, applicant_name, email, resume) VALUES(?,?,?,?)"
            );
            ps.setInt(1, jobId);
            ps.setString(2, name);
            ps.setString(3, email);
            ps.setString(4, resume);
            ps.executeUpdate();
            response.sendRedirect("jobs.jsp");
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}
