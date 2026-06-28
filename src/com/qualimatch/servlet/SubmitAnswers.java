package com.qualimatch.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.qualimatch.dao.Quizdao;

import code.qualimatch.database.Dbconnect;

@WebServlet("/submitanswer")
public class SubmitAnswers extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            int userId = Integer.parseInt(req.getParameter("user_id"));
            int jobId = Integer.parseInt(req.getParameter("job_id"));
            int hrId   = Integer.parseInt(req.getParameter("hr_id"));

            String[] answers = new String[20];
            for (int i = 1; i <= 20; i++) {
                String ans = req.getParameter("q" + i);
                answers[i - 1] = (ans != null) ? ans : "NA";
            }

            Quizdao dao = new Quizdao(Dbconnect.getConnect());
            boolean success = dao.saveAnswers(userId, jobId, hrId, answers);

            if (success) {
            	int score = dao.calculateScore(userId, jobId, hrId);
                System.out.println("Final Score: " + score);  // Optional log
                resp.sendRedirect("userpage.jsp");
            } else {
                resp.getWriter().println("❌ Failed to save your answers.");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
