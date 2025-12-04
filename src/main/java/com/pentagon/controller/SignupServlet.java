package com.pentagon.controller;

import java.io.*;
import java.sql.*;

import com.pentagon.model.AccountUser;
import com.pentagon.model.DBLogic;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;


@WebServlet("/signup")
public class SignupServlet extends HttpServlet{

 
   @Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
	  
	// TODO Auto-generated method stub
	    String name=req.getParameter("name");
	    String email=req.getParameter("email");
	    long phone=Long.parseLong(req.getParameter("phone"));
	    String pass=req.getParameter("password");							
	    
	    if(name!=null) {
	    try {
			boolean result=DBLogic.createAccount(name, email, pass, phone);
			if(result==true) {
				HttpSession s=req.getSession();
				s.setAttribute("name", name);
				resp.sendRedirect("login.jsp");
			}
			else {
				resp.sendRedirect("index.html");
			}
		} catch (SQLException | ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	    }
	    else {
	    	req.setAttribute("name", "Back");
			RequestDispatcher rd = req.getRequestDispatcher("login.jsp");
			rd.forward(req, resp);
	    }
		
	   

  }

}
