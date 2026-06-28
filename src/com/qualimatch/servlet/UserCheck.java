package com.qualimatch.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.qualimatch.dao.CandidateDao;
import com.qualimatch.dao.HRdao;
import com.qualimatch.entity.Candidate;

import code.qualimatch.database.Dbconnect;

@WebServlet("/usercheck")
public class UserCheck extends HttpServlet {
	private static final long serialVersionUID = 1L;
    
    public UserCheck() {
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
				
				HttpSession session = req.getSession();
				
				CandidateDao dao = new CandidateDao(Dbconnect.getConnect());
				Candidate data = dao.UserLoginCheck(email, password);
				if(data != null) {
					session.setAttribute("data",data);
					session.setAttribute("user_id", data.getUser_id()); 
					session.setAttribute("message", "Login successful!");
		            resp.sendRedirect("userpage.jsp");
				}
				else {
					session.setAttribute("message", "Something went wrong!");
		            resp.sendRedirect("candidate.jsp");
				}
			}
}
