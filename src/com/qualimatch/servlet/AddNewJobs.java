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

@WebServlet("/newaddjobs")
public class AddNewJobs extends HttpServlet {
	private static final long serialVersionUID = 1L;

    public AddNewJobs() {
        super();
        // TODO Auto-generated constructor stub
    }

	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		HttpSession session = req.getSession();
		Integer hrId = (Integer)session.getAttribute("hrId");
		if (hrId == null) {
			session.setAttribute("message", "Please login as HR to add jobs.");
			resp.sendRedirect("HRLogin.jsp");
			return;
		}
		String title = req.getParameter("title");
		String jobdesc = req.getParameter("jobdesc");
		String salary = req.getParameter("salary");
		String qualities = req.getParameter("qualities");
		String experience = req.getParameter("experience"); 
		
		Jobs jobs = new Jobs(title, jobdesc, salary, qualities, experience);
		jobs.setHrId(hrId);
		Jobsdao dao = new Jobsdao(Dbconnect.getConnect());
		
		boolean f = dao.insertjobs(jobs);
				if(f == false) {
					session.setAttribute("message", "Data inserted successful!");
		            resp.sendRedirect("Addjobs.jsp"); 
				}else {
					session.setAttribute("message", "Something went wrong!");
		            resp.sendRedirect("Addjobs.jsp");  
				}
	}
}