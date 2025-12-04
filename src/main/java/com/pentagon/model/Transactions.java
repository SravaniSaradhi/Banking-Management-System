package com.pentagon.model;

public class Transactions {
	
	private  int transactionId;
	private  String transactionType;
	private  String date;
	private  double amount;
	private  int accountId;
	
	public int getTransactionId() {
		return transactionId;
	}
	public String getTransactionType() {
		return transactionType;
	}
	public String getDate() {
		return date;
	}
	public double getAmount() {
		return amount;
	}
	public int getAccountId() {
		return accountId;
	}
	public void setTransactionId(int transactionId) {
		this.transactionId = transactionId;
	}
	public void setTransactionType(String transactionType) {
		this.transactionType = transactionType;
	}
	public void setDate(String date) {
		this.date = date;
	}
	public void setAmount(double amount) {
		this.amount = amount;
	}
	public void setAccountId(int accountId) {
		this.accountId = accountId;
	}
	
	
	
	

}
