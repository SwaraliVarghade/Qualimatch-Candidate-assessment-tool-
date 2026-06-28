package com.qualimatch.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.qualimatch.dao.Quizdao;
import com.qualimatch.entity.Candidate;
import com.qualimatch.entity.Quiz;

import code.qualimatch.database.Dbconnect;

@WebServlet("/updatequestion")
public class updateQuestion extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		    int qid = Integer.parseInt(request.getParameter("qid"));
		    String question = request.getParameter("question");
		    String option1 = request.getParameter("option1");
		    int op1_marks = Integer.parseInt(request.getParameter("op1_marks"));
		    String option2 = request.getParameter("option2");
		    int op2_marks = Integer.parseInt(request.getParameter("op2_marks"));
		    String option3 = request.getParameter("option3");
		    int op3_marks = Integer.parseInt(request.getParameter("op3_marks"));
		    String option4 = request.getParameter("option4");
		    int op4_marks = Integer.parseInt(request.getParameter("op4_marks"));

		    Quiz quiz = new Quiz(qid,op1_marks, op2_marks, op3_marks, op4_marks, question, option1, option2, option3, option4);
		    Quizdao dao = new Quizdao(Dbconnect.getConnect());
		    HttpSession session = request.getSession();
		    boolean updated = dao.updateQuiz(quiz);
		    
		    
		    if(updated == true) {
				Quiz updatedUser = dao.getQuestionById(qid);
			    session.setAttribute("data", updatedUser);	

			    session.setAttribute("succMsg", "Updated successfully");
			    response.sendRedirect("hrQuizpage.jsp");
			}else {
				session.setAttribute("errorMsg", "Something went wrong..!");
				response.sendRedirect("hrQuizpage.jsp");
			}
		}

	}

