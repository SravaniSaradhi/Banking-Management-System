package com.pentagon.controller;

import java.io.*;
import java.sql.SQLException;

import com.pentagon.model.AccountUser;
import com.pentagon.model.DBLogic;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/WithdrawServlet")
public class WithdrawServlet extends HttpServlet {
	
	
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		double amount=Double.parseDouble(req.getParameter("amount"));
		
		try {
			HttpSession s=req.getSession();
			String result=DBLogic.withdraw(amount);
			if(result=="withdrawSuccess") {
				AccountUser acc=new AccountUser();
				double balance=acc.getBalance();
				s.setAttribute("balance", acc.getBalance());
	            s.setAttribute("message", "Withdraw successful. New balance: ₹" + balance);
	            resp.sendRedirect("withdraw.jsp");
			}
			else if(result=="withdrawFailed"){
				 s.setAttribute("message", "Withdraw Failed");
				 resp.sendRedirect("withdraw.jsp");
			}
			else if(result=="insufficientBalance"){
				 s.setAttribute("message", "Insufficient Balance");
				 resp.sendRedirect("withdraw.jsp");
				
			}
			else {
				s.setAttribute("message", "N0 Record Found");
				 resp.sendRedirect("withdraw.jsp");
			}
			
		} catch (SQLException | ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
	}

}
