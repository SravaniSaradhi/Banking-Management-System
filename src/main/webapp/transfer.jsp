<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Transfer Money - Pentagon Space Bank</title>
  <style>
    @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap');
    *{margin:0;padding:0;box-sizing:border-box;font-family:'Poppins',sans-serif;}
    body{background: linear-gradient(135deg, #083344, #0e7490);color:#fff;min-height:100vh;display:flex;flex-direction:column;}
    nav{background:rgba(244,244,244,0.95);display:flex;justify-content:space-between;align-items:center;padding:10px 40px;box-shadow:0 4px 10px rgba(0,0,0,0.1);}
    .logo{font-size:22px;font-weight:600;color: #0e7490;}
    .nav-links{display:flex;align-items:center;gap:20px;}
    .nav-links a{text-decoration:none;color: #0e7490;;font-weight:600;}
    .nav-links a:hover{color:#1976d2;}
    .profile{position:relative;display:inline-block;}
    .profile-btn{display:flex;align-items:center;gap:8px;background:none;border:none;cursor:pointer;font-weight:600;color:#0d47a1;}
    .profile-icon{width:30px;height:30px;background:#0d47a1;color:#fff;border-radius:50%;display:flex;align-items:center;justify-content:center;}
    .dropdown{position:absolute;right:0;top:45px;background:#fff;min-width:220px;box-shadow:0 8px 20px rgba(0,0,0,0.2);border-radius:12px;padding:20px;opacity:0;visibility:hidden;transition:all 0.3s ease;}
    .profile:hover .dropdown{opacity:1;visibility:visible;}
    .dropdown p{margin:8px 0;font-size:14px;color:#0d47a1;}
    .logout-btn{display:block;text-align:center; background-color: #0e7490;;padding:8px;border-radius:8px;color:white;text-decoration:none;font-weight:500;margin-top:10px;}
    .logout-btn:hover{background:#ffffff;}
    .container{max-width:480px;margin:auto;margin-top:80px;background:rgba(255,255,255,0.95);border-radius:20px;box-shadow:0 10px 25px rgba(0,0,0,0.3);padding:40px;text-align:center;color:#0d47a1;animation:fadeIn 0.8s ease;}
    @keyframes fadeIn{from{opacity:0;transform:translateY(20px);}to{opacity:1;transform:translateY(0);}}
    input{width:100%;padding:12px;margin:12px 0;border-radius:10px;border:1px solid #90caf9;font-size:16px;}
    button{ background-color: #0e7490;color:white;border:none;padding:12px 25px;border-radius:10px;font-size:16px;cursor:pointer;transition:0.3s;}
    button:hover{background:white;transform:scale(1.05);color:#0e7490;}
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
  <h2 style="color: #0e7490;">💸 Transfer Money</h2>
  <form action="TransferServlet" method="post">
    <input type="number" name="receiverId" placeholder="Receiver Account ID" required>
    <input type="number" name="amount" placeholder="Enter amount" required>
    <button type="submit">Transfer</button>
  </form>
  <% String message = (String)session.getAttribute("message"); 
     if (message != null) { %>
    	 <p class="message"><%= message %></p>
  <%  } %>
</div>

<footer>© 2025 Pentagon Space Bank | All Rights Reserved</footer>
</body>
</html>
