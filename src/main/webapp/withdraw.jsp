<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>
<!DOCTYPE html>
<html>
<head>
  <title>Withdraw Money</title>
  <style>
    body {
      background: linear-gradient(135deg, #083344, #0e7490);
      font-family: 'Poppins', sans-serif;
      display: flex;
      justify-content: center;
      align-items: center;
      height: 100vh;
      color: #fff;
    }
    .form-box {
      background: #ffffff;
      color: #083344;
      padding: 40px 30px;
      border-radius: 15px;
      width: 350px;
      text-align: center;
      box-shadow: 0 8px 25px rgba(0,0,0,0.2);
      animation:fadeIn 0.8s ease;
    }
     @keyframes fadeIn {
     from{opacity:0;transform:translateY(20px);}
     to{opacity:1;transform:translateY(0);}
     }
    input {
      width: 90%;
      padding: 10px;
      margin: 15px 0;
      border-radius: 8px;
      border: 1px solid #ccc;
      font-size: 16px;
    }
    button {
      width: 100%;
      padding: 12px;
      background-color: #0e7490;
      color: white;
      border: none;
      border-radius: 8px;
      font-size: 16px;
      cursor: pointer;
      transition: 0.3s;
    }
    button:hover {
      background-color: #083344;
    }
    .message {
      color: black;
      font-weight: 600;
      margin-top: 15px;
    }
    /* Navbar */
    nav {
      background:rgba(244,244,244,0.95);
      display: flex;
      justify-content: space-between;
      align-items: center;
      padding: 15px 50px;
      box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
      position:fixed;
      top:0px;
      left:opx;
      width:100vw;
      
    }

    .logo {
      background: #ffffff;
      color: #0e7490;
      border-radius: 50px;
      padding: 10px 25px;
      font-size: 22px;
      font-weight: 600;
      letter-spacing: 1px;
      transition: 0.3s;
      margin-left:3%;
    }

    .logo:hover {
      background: #0e7490;
      color: #ffffff;
      border-color: #ffffff;
    }

    .nav-links a {
      text-decoration: none;
      margin: 0 15px;
      color: #0e7490;
      font-weight: 500;
      transition: 0.3s;
      padding-right:20%;
     
    }

    .nav-links a:hover {
      color: black;
    }
    
  </style>
</head>
<body>
<nav>
    <div class="logo">🏦 Pentagon Space Bank</div>
    <div class="nav-links">
      <a href="dashboard.jsp">DashBoard</a>
      
    </div>
  </nav>

<div class="form-box">
  <h2>Withdraw Money</h2>
  <form action="WithdrawServlet" method="post">
    <input type="number" name="amount" step="0.01" placeholder="Enter amount" required>
    <button type="submit">Withdraw</button>
  </form>

  <% String message = (String)session.getAttribute("message"); 
     if (message != null) { %>
    	 <p class="message"><%= message %></p>
  <%  } %>
       
 
</div>

</body>
</html>
    