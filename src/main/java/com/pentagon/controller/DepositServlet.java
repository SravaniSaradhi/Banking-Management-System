package com.pentagon.controller;

import java.io.IOException;
import java.sql.SQLException;

import com.pentagon.model.AccountUser;
import com.pentagon.model.DBLogic;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.*;
import jakarta.servlet.http.*;

@WebServlet("/DepositServlet")
public class DepositServlet extends HttpServlet{
	
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		double amount=Double.parseDouble(req.getParameter("amount"));
		
		HttpSession s=req.getSession();
		try {
			boolean result=DBLogic.deposit(amount);
			if(result==true) {
				AccountUser acc=new AccountUser();
				double balance=acc.getBalance();
				s.setAttribute("balance", acc.getBalance());
				s.setAttribute("message","Deposit Successful . New Balance :  "+balance);
				resp.sendRedirect("deposit.jsp");
			}
			else {
				s.setAttribute("message","Deposit Failed");
				resp.sendRedirect("deposit.jsp");
				
			}
		} catch (SQLException | ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
	}

}
