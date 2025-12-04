<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Login Page</title>
  <style>
    @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap');

    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
      font-family: 'Poppins', sans-serif;
    }

    body {
      height: 100vh;
      display: flex;
      justify-content: center;
      align-items: center;
      background: linear-gradient(135deg, #083344, #0e7490);
    }

    .main {
      background: #ffffff;
      padding: 40px 35px;
      border-radius: 16px;
      width: 340px;
      text-align: center;
      box-shadow: 0 8px 25px rgba(0, 0, 0, 0.2);
       animation: fadeIn 1s ease;
      backdrop-filter: blur(10px);
    }
    @keyframes fadeIn {
      from { opacity: 0; transform: translateY(-30px); }
      to { opacity: 1; transform: translateY(0); }
    }
    h1{
    color: #083344;
    }

    h2 {
      margin-top:20px;
      margin-bottom: 25px;
      color: #083344;
      font-size: 26px;
      font-weight: 600;
    }

    input {
      width: 100%;
      padding: 12px;
      margin: 12px 0;
      border: 1.5px solid #0e7490;
      border-radius: 30px;
      background: #f9fbfc;
      color: #083344;
      font-size: 15px;
      transition: 0.3s ease;
    }

    input:focus {
      outline: none;
      border-color: #f4b400;
      box-shadow: 0 0 5px rgba(244, 180, 0, 0.6);
    }

    input::placeholder {
      color: #555;
    }

    .button {
      width: 100%;
      padding: 12px;
      margin-top: 18px;
      background-color: #0e7490;
      border: none;
      border-radius: 30px;
      color: white;
      font-weight: 600;
      font-size: 16px;
      cursor: pointer;
      transition: 0.3s ease;
    }

    .button:hover {
      background-color: white;
      color: #0e7490;
    }

    .footer-text {
      margin-top: 15px;
      font-size: 14px;
      color: #083344;
    }

    .footer-text a {
      color: #0e7490;
      text-decoration: none;
      font-weight: 600;
    }

    .footer-text a:hover {
      color: #f4b400;
    }
  </style>
</head>
<body>
  <div class="main">
    <% String name = (String)session.getAttribute("name"); 
       if(name == null) { name = "back"; } %>
       <h1>Welcome <%=name %></h1>
    <h2>Login to your Account</h2>
    <form action="login" method="post">
      <input type="email" placeholder="Email" name="email" required />
      <input type="password" placeholder="Password" name="password" required />
      <button class="button" type="submit">Login</button>
    </form>
    <div class="footer-text">
      Don’t have an account? <a href="signup.jsp">SignUp</a>
    </div>
  </div>
</body>
</html>
