<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.pentagon.model.Transactions" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Transaction History - Pentagon Space Bank</title>
  <style>
    @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap');
    *{margin:0;padding:0;box-sizing:border-box;font-family:'Poppins',sans-serif;}
    body{background: linear-gradient(135deg, #083344, #0e7490);color:#fff;min-height:100vh;display:flex;flex-direction:column;}
    nav{background:rgba(244,244,244,0.95);display:flex;justify-content:space-between;align-items:center;padding:10px 40px;box-shadow:0 4px 10px rgba(0,0,0,0.1);}
    .logo{font-size:22px;font-weight:600; color: #0e7490;}
    .nav-links{display:flex;align-items:center;gap:20px;}
    .nav-links a{text-decoration:none; color: #0e7490;font-weight:600;}
    .container{max-width:800px;margin:auto;margin-top:80px;background:rgba(255,255,255,0.95);border-radius:20px;box-shadow:0 10px 25px rgba(0,0,0,0.3);padding:40px;color:#0d47a1;animation:fadeIn 0.8s ease;}
    table{width:100%;border-collapse:collapse;margin-top:20px;}
    th,td{padding:12px;text-align:left;border-bottom:1px solid #ccc;}
    td{color: #0e7490;}
    th{ background: #0e7490;;color:#fff;}
    @keyframes fadeIn{from{opacity:0;transform:translateY(20px);}to{opacity:1;transform:translateY(0);}}
    footer{text-align:center;margin-top:auto;padding:20px;font-size:13px;color:white;opacity:0.8;}
  </style>
</head>
<body>
<nav>
  <div class="logo">🏦 Pentagon Space Bank</div>
  <div class="nav-links">
    <a href="dashboard.jsp">DashBoard</a>
  </div>
</nav>

<div class="container">
  <h2 style="color: #0e7490;">📜 Transaction History</h2>
  <table>
    <tr>
      <th>Date</th>
      <th>Type</th>
      <th>Amount</th>
      <th>Receiver / Sender</th>
      <th>Status</th>
    </tr>

    <%
      List<Transactions> history = (List<Transactions>)session.getAttribute("history");
      if (history != null && !history.isEmpty()) {
        for (Transactions t : history) {
    %>
      <tr>
        <td><%= t.getDate() %></td>
        <td><%= t.getTransactionType() %></td>
        <td>₹ <%= t.getAmount() %></td>
        <td><%= t.getAccountId() %></td>
        <td>Success</td>
      </tr>
    <%
        }
      } else {
    %>
      <tr>
        <td colspan="5" style="text-align:center;color:#999;">No transactions yet.</td>
      </tr>
    <%
      }
    %>
  </table>
</div>

<footer>© 2025 Pentagon Space Bank | All Rights Reserved</footer>
</body>
</html>
