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

/**
 * Servlet implementation class HRchecking
 */
@WebServlet("/hrcheck")
public class HRchecking extends HttpServlet {
	private static final long serialVersionUID = 1L;
 
    public HRchecking() {
        super();
        // TODO Auto-generated constructor stub
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
		
		String hrname = req.getParameter("hrname");
		String password = req.getParameter("password");
		
		HttpSession session = req.getSession();
		
		HRdao dao = new HRdao(Dbconnect.getConnect());
		int hrId = dao.checkLogin(hrname, password);
		if(hrId != -1) {
			session.setAttribute("hrId",hrId);
			session.setAttribute("message", "Login successful!");
            resp.sendRedirect("HRmain.jsp");
		}
		else {
			session.setAttribute("message", "Something went wrong!");
            resp.sendRedirect("HRLogin.jsp");
		}
	}

}
