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

@WebServlet("/updateuser")
public class Updateuser extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    public Updateuser() {
        super();
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String user_name = req.getParameter("user_name");
		String address = req.getParameter("address");
		String password = req.getParameter("password");
		String email = req.getParameter("email");
		String mobile = req.getParameter("mobile");
		String qualification = req.getParameter("qualification");
		String gender = req.getParameter("gender");
		int user_id = Integer.parseInt(req.getParameter("user_id"));
		
		Candidate user = new Candidate(user_id, email, password, user_name, mobile, qualification, gender, address);
		CandidateDao dao = new CandidateDao(Dbconnect.getConnect());
		HttpSession session = req.getSession();
		boolean f = dao.InsertEditData(user);
		
		if(f == true) {
			Candidate updatedUser = dao.getuser(user_id);
		    session.setAttribute("data", updatedUser);	

		    session.setAttribute("succMsg", "Updated successfully");
		    resp.sendRedirect("userpage.jsp");
		}else {
			session.setAttribute("errorMsg", "Something went wrong..!");
			resp.sendRedirect("userpage.jsp");
		}
	}

}
