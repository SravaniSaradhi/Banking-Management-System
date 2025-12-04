package com.pentagon.controller;

import java.io.IOException;
import java.sql.SQLException;

import com.pentagon.model.AccountUser;
import com.pentagon.model.DBLogic;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/TransferServlet")
public class TransferServlet extends HttpServlet {
	  
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		int rec_id=Integer.parseInt(req.getParameter("receiverId"));
		double amount=Double.parseDouble(req.getParameter("amount"));
		HttpSession s=req.getSession();
		
		try {
			String result=DBLogic.transfer(rec_id, amount);
			AccountUser acc=new AccountUser();
			if(result=="transferSuccessfull") {
				s.setAttribute("message", "Transaction Successful");
				s.setAttribute("balance", acc.getBalance());
				resp.sendRedirect("transfer.jsp");
			}
			else if(result=="transferFailed") {
				s.setAttribute("message", "Transaction Failed");
				s.setAttribute("balance", acc.getBalance());
				resp.sendRedirect("transfer.jsp");
			}
			else if(result=="insufficientBalance") {
				s.setAttribute("message", "Insufficinet Balance");
				s.setAttribute("balance", acc.getBalance());
				resp.sendRedirect("transfer.jsp");
			}
			else if(result=="invalidAccountId") {
				s.setAttribute("message", "Invalid Account Number");
				s.setAttribute("balance", acc.getBalance());
				resp.sendRedirect("transfer.jsp");
			}
			else {
				s.setAttribute("message", "There is a issue with in  the Transaction");
				s.setAttribute("balance", acc.getBalance());
				resp.sendRedirect("transfer.jsp");
				
			}
			
		} catch (ClassNotFoundException | SQLException e) {
			
			e.printStackTrace();
		}
		
	}

}
