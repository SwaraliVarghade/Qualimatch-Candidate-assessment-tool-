package com.qualimatch.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import com.qualimatch.dao.HRdao;
import com.qualimatch.entity.HR;

import code.qualimatch.database.Dbconnect;

@WebServlet("/register")
public class RegisterHR extends HttpServlet {
	private static final long serialVersionUID = 1L;
	
    public RegisterHR() {
        super();
        // TODO Auto-generated constructor stub
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String hrname = req.getParameter("hrname");
		String mobile = req.getParameter("mobile");
		String password = req.getParameter("password");
		String designation = req.getParameter("designation");
				
		HR hr = new HR(hrname, mobile, password, designation);
		HRdao dao = new HRdao(Dbconnect.getConnect());
		
		HttpSession session = req.getSession();
		boolean f = dao.insertData(hr);
				if(f == false) {
					session.setAttribute("message", "Data inserted successful!");
		            resp.sendRedirect("addHR.jsp"); 
				}else {
					session.setAttribute("message", "Something went wrong!");
		            resp.sendRedirect("addHR.jsp");  
				}
	}

}
