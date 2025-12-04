package com.pentagon.controller;

import java.io.IOException;
import java.sql.SQLException;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import com.pentagon.model.*;
import java.util.*;


@WebServlet("/HistoryServlet")
public class HistoryServlet extends HttpServlet {
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		 
		HttpSession s=req.getSession();
		int accNum=(Integer)s.getAttribute("id");
		
		try {
			List<Transactions> history=DBLogic.transactionHistory(accNum);
			
			
			if(history!=null) {
				
				RequestDispatcher rd = req.getRequestDispatcher("history.jsp");
				s.setAttribute("history", history);
	            rd.forward(req, resp);

			}
			else {
				s.setAttribute("history", " Oops...Cannot Fetch History");
				RequestDispatcher rd = req.getRequestDispatcher("history.jsp");
	            rd.forward(req, resp);
			}
			
		} catch (SQLException e) {
						
			e.printStackTrace();
		}
		 
		
	}
	

}
