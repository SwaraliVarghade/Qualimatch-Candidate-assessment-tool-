package com.qualimatch.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/admincheck")
public class AdminChecking extends HttpServlet {
	private static final long serialVersionUID = 1L;
    
    public AdminChecking() {
        super();
        // TODO Auto-generated constructor stub
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}


	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String Cusername = "Admin";
		String Cpassword = "Admin123";
		
		String username = req.getParameter("username");
		String password = req.getParameter("password");
		
		HttpSession session = req.getSession();
		
		if (username != null && password != null ) {
	        if (username.equals(Cusername) && password.equals(Cpassword)) {
	        	session.setAttribute("message", "Login successful!");
	            resp.sendRedirect("adminmain.jsp"); 
	        } else {
	        	session.setAttribute("message", "Invalid credentials.");
	            resp.sendRedirect("admin.jsp"); // back to login
	        }
		}
	}

}
