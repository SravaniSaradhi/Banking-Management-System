
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>About - Pentagon Space Bank</title>
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: #f9fbfc;
            color: #1a1a1a;
            margin: 0;
            padding: 0;
        }

        nav {
            background: linear-gradient(90deg, #083344, #0e7490);
            padding: 15px 40px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            color: white;
        }

        .logo { font-weight: 600; font-size: 22px; }
        .nav-links a { color: white; text-decoration: none; margin-left: 20px; transition: 0.3s; }
        .nav-links a:hover { color: #f4b400; }

        .container {
            max-width: 900px;
            margin: 50px auto;
            background: #ffffff;
            padding: 40px;
            border-radius: 20px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.1);
        }

        h1,h2 { 
        color: #0e7490; 
        margin-bottom: 20px; 
        }
        p { 
        font-size: 16px; 
        line-height: 1.6;
         margin-bottom: 15px;
         text-align:justify;
          }
    </style>
</head>
<body>

    <!-- Navbar -->
    <nav>
        <div class="logo"> Pentagon Space Bank</div>
        <div class="nav-links">
            <a href="dashboard.jsp">Home</a>
            
        </div>
    </nav>

    <!-- About Content -->
    <div class="container">
        <h1>About Pentagon Space Bank</h1>
        <%String name = (String)session.getAttribute("name"); %>
        <h2>Hi, <%=name %></h2>
        <p>
            Pentagon Space Bank is a modern, technology-driven financial institution committed to providing secure, convenient, and efficient banking solutions for individuals and businesses. 
            Our mission is to empower our customers with seamless digital banking experiences while maintaining the highest standards of trust, transparency, and innovation.
        </p>
        <p>
            With a focus on customer satisfaction, Pentagon Space Bank offers a wide range of services, including account management, fund transfers, deposits, withdrawals, and real-time transaction monitoring.
             Leveraging advanced digital platforms, our bank ensures fast, reliable, and safe banking for all users.
        </p>
        <p>
            At Pentagon Space Bank, we combine cutting-edge technology with expert financial guidance to make banking accessible, simple, and efficient.
             Our goal is to create a banking ecosystem where customers can confidently manage their finances anytime, anywhere.
        </p>
    </div>

</body>
</html>
