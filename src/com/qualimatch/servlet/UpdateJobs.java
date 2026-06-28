package com.qualimatch.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.qualimatch.dao.Jobsdao;
import com.qualimatch.entity.Jobs;

import code.qualimatch.database.Dbconnect;

@WebServlet("/updatejobs")
public class UpdateJobs extends HttpServlet {
	private static final long serialVersionUID = 1L;
  
    public UpdateJobs() {
        super();
        // TODO Auto-generated constructor stub
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
		String title = req.getParameter("title");
		String jobdesc = req.getParameter("jobdesc");
		String salary = req.getParameter("salary");
		String qualities = req.getParameter("qualities");
		String experience = req.getParameter("experience");
		int id = Integer.parseInt(req.getParameter("id"));
		
		Jobs jobs = new Jobs(id, title, jobdesc, salary, qualities, experience);
		Jobsdao dao = new Jobsdao(Dbconnect.getConnect());
		HttpSession session = req.getSession();
		boolean f = dao.updatejobsto(jobs);
		
		if(f == true) {
			session.setAttribute("succMsg", "Updated successfully");
			resp.sendRedirect("ViewJobs.jsp");
		}else {
			session.setAttribute("errorMsg", "Something went wrong..!");
			resp.sendRedirect("ViewJobs.jsp");
		}

	}
}