package com.qualimatch.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.qualimatch.dao.CandidateDao;
import com.qualimatch.dao.Jobsdao;
import com.qualimatch.entity.Candidate;
import com.qualimatch.entity.Jobs;

import code.qualimatch.database.Dbconnect;

@WebServlet("/registeruser")
public class RegisterUser extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    public RegisterUser() {
        super();
        // TODO Auto-generated constructor stub
    }
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String email = req.getParameter("email");
		String password = req.getParameter("password");
		String user_name = req.getParameter("user_name");
		String mobile = req.getParameter("mobile");
		String qualification = req.getParameter("qualification");
		String gender = req.getParameter("gender");
		String address = req.getParameter("address");
		
		Candidate Cand = new Candidate(email, password, user_name, mobile, qualification, gender, address);
		CandidateDao dao = new CandidateDao(Dbconnect.getConnect());
		HttpSession session = req.getSession();
		boolean f = dao.insertCandidate(Cand);
				if(f == true) {
					session.setAttribute("message", "Data inserted successful!");
		            resp.sendRedirect("candidate.jsp"); 
				}else {
					session.setAttribute("message", "Something went wrong!");
		            resp.sendRedirect("candidate.jsp");  
				}
	}

}
