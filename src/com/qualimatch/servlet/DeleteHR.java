package com.qualimatch.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.qualimatch.dao.HRdao;

import code.qualimatch.database.Dbconnect;

@WebServlet("/deletehr")
public class DeleteHR extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    public DeleteHR() {
        super();
        // TODO Auto-generated constructor stub
    }

	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		int id = Integer.parseInt(req.getParameter("id"));
		HRdao dao = new HRdao(Dbconnect.getConnect());
		boolean f = dao.DeleteHR(id);
		HttpSession session = req.getSession();
		if(f == true) {
			session.setAttribute("succMsg", "delete successfully");
			resp.sendRedirect("removeHR.jsp");
//			System.out.println("Insert data successfully..!");
		}else {
			session.setAttribute("errorMsg", "Something went wrong..!");
			resp.sendRedirect("removeHR.jsp");
//			System.out.println("Insert data successfully..!");
		}
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}