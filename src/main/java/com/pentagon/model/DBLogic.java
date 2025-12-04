package com.pentagon.model;

import java.sql.*;

import java.util.*;

import com.pentagon.DBConnection.ProvideConnection;


public class DBLogic {
	
	public static Connection con;
	public static PreparedStatement ps;
	public static int id;
	public static boolean createAccount(String name,String email,String password,long phone) throws SQLException, ClassNotFoundException {
		con=ProvideConnection.giveConnection(); 
		String iqry="insert into bankdata(name,email,phone,password,balance) values(?,?,?,?,?)";
		ps=con.prepareStatement(iqry);
		ps.setString(1,name);
		ps.setString(2, email);
		ps.setLong(3, phone);
		ps.setString(4, password);
		ps.setDouble(5, 0.0);
	   
	    int rs=ps.executeUpdate();
		if(rs>0) {
			return true;
		}
		else {
			return false;
		}
		
	}
	
	//Login
	public static AccountUser login(String email, String password) throws SQLException, ClassNotFoundException{
		con=ProvideConnection.giveConnection(); 
		String sqry="select * from bankdata where email=? and password=?";
		ps=con.prepareStatement(sqry);
		ps.setString(1, email);
		ps.setString(2, password);
		ResultSet rs=ps.executeQuery();
		if(rs.next()) {
				id=rs.getInt("id");
				String name=rs.getString("name");
				String mail=rs.getString("email");
				String pass=rs.getString("password");
				long phone=rs.getLong("phone");
				double balance=rs.getDouble("balance");
				
				AccountUser a=new AccountUser();
				a.setId(id);
				a.setName(name);
				a.setEmail(mail);
				a.setPassword(pass);
				a.setBalance(balance);
	            a.setPhone(phone);	
            
            return a;
		}
		
		else {
			return null;
		}
		
		
	}
	
	//withdraw
	public static String withdraw(double amount) throws SQLException,ClassNotFoundException {
				String qry="select balance from bankdata where id=?";
				ps=con.prepareStatement(qry);
				ps.setInt(1,id);
				ResultSet r=ps.executeQuery();
				if(r.next()) {
					if(amount<=r.getDouble("balance")) {
						String qry1="update bankdata set balance=balance-? where id=?";
						ps=con.prepareStatement(qry1);
						ps.setDouble(1, amount);
						ps.setInt(2, id);
						int rs=ps.executeUpdate();
						if(rs>0) {
							String sqry="select balance from bankdata where id=?";
							 ps=con.prepareStatement(sqry);
							 ps.setInt(1,id);
							 ResultSet rs1=ps.executeQuery();
							 if(rs1.next()) {
								 double balance=rs1.getDouble("balance");
								 AccountUser a=new AccountUser();
								 a.setBalance(balance);
								 recordTransaction("Withdrawn From",amount,id);
								 
							 }
							return "withdrawSuccess";
						}
						else {
							
							return "withdrawFailed";
						}
					}
					else {
						
						return "insufficientBalance" ;
					}
				}
				else {
					
					return "noRecordFound";
				}
				
				
				
				
		 }
	
	 //Deposit
	public  static boolean deposit(double amount) throws SQLException,ClassNotFoundException {
		 
			String qry="update bankdata set balance=balance+? where id=?";
			ps=con.prepareStatement(qry);
			ps.setDouble(1, amount);
			ps.setInt(2, id);
			int r=ps.executeUpdate();
			if(r>0) {
				 String sqry="select balance from bankdata where id=?";
				 ps=con.prepareStatement(sqry);
				 ps.setInt(1,id);
				 ResultSet rs=ps.executeQuery();
				 if(rs.next()) {
					 double balance=rs.getDouble("balance");
					 AccountUser a=new AccountUser();
					 a.setBalance(balance);
					 recordTransaction("Deposited To",amount,id);
					 
				 }
				 
				 return true;
			}
			else {
				System.out.println("Deposit failed");
				return false;
			}
		 
	 }
	
	//viewAccount
		public static AccountUser viewAccount() throws SQLException,ClassNotFoundException {
			 System.out.println("Your Account Information-----");
			 String qry="select * from bankdata where id=?";
			 ps=con.prepareStatement(qry);
			 ps.setInt(1, id);
			 ResultSet rs=ps.executeQuery();
			if(rs.next()) {
//				id=rs.getInt("id");
				String name=rs.getString("name");
				String mail=rs.getString("email");
				String pass=rs.getString("password");
				long phone=rs.getLong("phone");
				double balance=rs.getDouble("balance");
				AccountUser a=new AccountUser();
				a.setId(id);
				a.setName(name);
				a.setEmail(mail);
				a.setPhone(phone);
				a.setBalance(balance);
				return a;
				
			}
			else {
				return null;
			}
			 
			 
		 }
		
		 //Transfer Amount
		public static String transfer(int rec_id,double amount) throws SQLException,ClassNotFoundException {
			
			
			try {
			 con.setAutoCommit(false);	
			 String query="select id from bankdata where id=?";
				ps=con.prepareStatement(query);
				ps.setInt(1, rec_id);
				ResultSet result=ps.executeQuery();
				if(result.next()) {
					String seqry="select balance from bankdata where id=?";
					 ps=con.prepareStatement(seqry);
					 ps.setInt(1,id);
					 ResultSet r=ps.executeQuery();
					 if(r.next()) {
							if(amount<=r.getDouble("balance")) {
						     
							 String qry="update bankdata set balance=balance-? where id=?";
							 ps=con.prepareStatement(qry);
							 ps.setDouble(1, amount);
							 ps.setInt(2, id);
							 int r1=ps.executeUpdate();
							 if(r1>0) {
								 //setting balance
								 String sqry="select balance from bankdata where id=?";
								 ps=con.prepareStatement(sqry);
								 ps.setInt(1,id);
								 ResultSet rs=ps.executeQuery();
								 if(rs.next()) {
									 double balance=rs.getDouble("balance");
									 AccountUser a=new AccountUser();
									 a.setBalance(balance);
									 recordTransaction("Debited",amount,id);
								   }
								 else {
									 return "noRecordFound";
								 }
						 
						 //crediting amount
						 String qry1="update bankdata set balance=balance+? where id=?";
						 ps=con.prepareStatement(qry1);
						 ps.setDouble(1, amount);
						 ps.setInt(2, rec_id);
						 int r2=ps.executeUpdate();
						 if(r2>0) {
							 recordTransaction("Credited",amount,rec_id);
//							 System.out.println("Amount Credited");
//							 recordTransaction("Credit",amount,rec_id);
							 
							 }
						 else {
							return "noRecorFound";
						 }
						 
					 }
					 else {
						 return "transferFailed";
					 }
							
							return "transferSuccessfull";
							}
							else {
								return "insufficientBalance";
							}
							}
					
				}
				else {
					return "invalidAccountId";
				}
			 
			}
			
			 catch(SQLException e){
				 try {
					 System.out.println("Transfer Failed!!!");
					 con.rollback();
				 }
				 catch(SQLException e1) {
					 e1.printStackTrace();
				 }
				 
			 }
			 finally {
				 try {
					 con.setAutoCommit(true);
				 }
				 catch(SQLException e) {
					 e.printStackTrace();
				 }
			 }
				 
			 
			 return "transferSuccessfull";

			 
			 
			}
		 
		 
		 //RecordTransactionHistory
	public static void recordTransaction(String type,double amount,int id) throws SQLException {
			 String qry="insert into transactions(type,amount,acc_id,date)values(?,?,?,now())";
			 ps=con.prepareStatement(qry);
			 ps.setString(1, type);
			 ps.setDouble(2, amount);
			 ps.setInt(3, id);		 
			 int r=ps.executeUpdate();
			 
			 
			 
		 }
	
	//Transaction History
	public  static  List<Transactions> transactionHistory(int id) throws SQLException {
		 List<Transactions> list = new ArrayList<>();
		 String qry="select * from transactions where acc_id=?";
		 ps=con.prepareStatement(qry);
		 ps.setInt(1,id);
		 ResultSet rs=ps.executeQuery();
		 while(rs.next()) {
			   Transactions t=new Transactions();
			    t.setTransactionId(rs.getInt("transaction_id"));
		        t.setAccountId(rs.getInt("acc_id"));
		        t.setTransactionType(rs.getString("type"));
		        t.setDate(rs.getString("date"));
		        t.setAmount(rs.getDouble("amount"));
		        list.add(t);
		       
			  
		}
		 return list;
  }

	
}
