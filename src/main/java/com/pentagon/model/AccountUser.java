package com.pentagon.model;

public class AccountUser {
	  private static int id;
	  private static String name;
	  private static String email;
	  private static long phone;
	  private static String password;
	  private static double balance;
	  
	  public String getName() {
	    return name;
	  }
	  public void setName(String name) {
	    this.name = name;
	  }
	  public String getEmail() {
	    return email;
	  }
	  public void setEmail(String email) {
	    this.email = email;
	  }
	  public long getPhone() {
	    return phone;
	  }
	  public void setPhone(long phone) {
	    this.phone = phone;
	  }
	  public String getPassword() {
	    return password;
	  }
	  public void setPassword(String password) {
	    this.password = password;
	  }
	  public  double getBalance() {
		return balance;
	  }
	  public  void setBalance(double balance) {
		this.balance = balance;
	  }
	  public  int getId() {
		return id;
	  }
	  public  void setId(int id) {
		this.id = id;
	  }
	  
}
