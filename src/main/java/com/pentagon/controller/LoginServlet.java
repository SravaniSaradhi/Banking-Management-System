package com.pentagon.controller;

import java.io.*;
import java.sql.SQLException;

import com.pentagon.model.AccountUser;
import com.pentagon.model.DBLogic;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/login")
public class LoginServlet extends HttpServlet{

       
      @Override
    	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
	      
	  
		    // TODO Auto-generated method stub
		    String email=req.getParameter("email");
		    String pass=req.getParameter("password");
		    AccountUser a=new AccountUser();
		    String name=a.getName();
		    
		    try {
				AccountUser acc=DBLogic.login(email, pass);
				 if(acc!=null) {
					 HttpSession s=req.getSession();
					
						s.setAttribute("id", acc.getId());
						s.setAttribute("name", acc.getName());
						s.setAttribute("email", acc.getEmail());
						s.setAttribute("phone", acc.getPhone());
						s.setAttribute("password", acc.getPassword());
						s.setAttribute("balance", acc.getBalance());
						
					    resp.sendRedirect("dashboard.jsp");
				 }
				 else {
					 resp.sendRedirect("signup.html");
				 }
				
			} catch (SQLException | ClassNotFoundException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
    		
    	}

}