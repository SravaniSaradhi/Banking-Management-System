<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Dashboard</title>
  <style>
    @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap');

    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
      font-family: 'Poppins', sans-serif;
    }

    html, body {
      height: 100%;
    }

    body {
      display: flex;
      flex-direction: column;
      background: #f9fbfc;
      color: #1a1a1a;
    }

    /* Navbar */
    nav {
      background: linear-gradient(90deg, #083344, #0e7490);
      display: flex;
      justify-content: space-between;
      align-items: center;
      padding: 15px 40px;
      box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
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
    }

    .logo:hover {
      background: #0e7490;
      color: #ffffff;
      border-color: #ffffff;
    }

    .nav-links a {
      text-decoration: none;
      margin: 0 15px;
      color: #ffffff;
      font-weight: 500;
      transition: 0.3s;
    }

    .nav-links a:hover {
      color: #f4b400;
    }

    /* Dashboard */
    .dashboard {
      flex: 1;
      display: flex;
      flex-direction: column;
      align-items: center;
      justify-content: center;
      text-align: center;
      padding-bottom: 50px;
    }

    .dashboard h1 {
      font-size: 34px;
      margin-bottom: 10px;
      color: #083344;
    }

    .dashboard p {
      font-size: 17px;
      margin-bottom: 40px;
      color: #555;
    }

    /* Cards */
    .card-container {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
      gap: 25px;
      width: 100%;
      max-width: 1000px;
      padding: 0 30px;
    }

    .card {
      background: #ffffff;
      border-radius: 20px;
      padding: 30px 20px;
      text-align: center;
      color: #1a1a1a;
      box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
      transition: all 0.3s ease;
      cursor: pointer;
      border-top: 4px solid transparent;
    }

    .card:hover {
      transform: translateY(-8px);
      border-top: 4px solid #0e7490;
      background: #e0f7fa;
      box-shadow: 0 12px 25px rgba(0, 0, 0, 0.2);
    }

    .card h3 {
      font-size: 18px;
      font-weight: 600;
      margin-top: 15px;
      color: #0e7490;
    }

   
    footer {
      text-align: center;
      color: #ffffff;
      font-size: 14px;
      padding: 20px;
      background: linear-gradient(90deg, #0e7490, #083344);
      letter-spacing: 0.5px;
      margin-top: auto;
    }

    @media (max-width: 768px) {
      .nav-links {
        display: flex;
        flex-direction: column;
        align-items: center;
      }

      .nav-links a {
        margin: 8px 0;
       
      }

      .card-container {
        width: 90%;
      }
      a{
       text-decoration:none;
      }
    }
	  
	/* Side Panel */
	.side-panel {
	  height:70%;
	  width: 0;
	  position: fixed;
	  top: 0;
	  right: 0;
	  background-color: #ffffff;
	  overflow-x: hidden; /* hides content when width=0 */
	  transition: width 0.4s ease;
	  box-shadow: -5px 0 15px rgba(0, 0, 0, 0.2);
	  z-index: 999;
	  border-left: 4px solid #0e7490;
	  padding: 0; /* Start with no padding */
	}
	
	.side-panel.open {
	  padding: 40px 25px; /* Padding visible only when open */
	}
	
	.close-btn {
	  position: absolute;
	  top: 15px;
	  right: 25px;
	  font-size: 28px;
	  color: #0e7490;
	  cursor: pointer;
	}
	
	.profile-header {
	  text-align: center;
	  margin-top: 40px;
	}
	
	.profile-icon {
	  font-size: 60px;
	  color: #0e7490;
	}
	
	.profile-header h2 {
	  margin-top: 10px;
	  color: #083344;
	  font-weight: 600;
	}
	
	.profile-details {
	  margin-top: 30px;
	  font-size: 16px;
	  color: #333;
	  line-height: 1.8;
	}
	
	.profile-details p strong {
	  color: #0e7490;
	}
	
	.logout-btn {
	  width: 100%;
	  padding: 12px;
	  margin-top: 25px;
	  background-color: #0e7490;
	  color: white;
	  border: none;
	  border-radius: 8px;
	  cursor: pointer;
	  transition: 0.3s;
	  font-size: 16px;
	  font-weight: 600;
	}
	
	.logout-btn:hover {
	  background-color: #083344;
	}
	
	
		  
  </style>
</head>
<body>

  <!-- NavBar -->
  <nav>
    <div class="logo">🏦 Pentagon Space Bank</div>
    <div class="nav-links">
      <a href="about.jsp">About</a>
      <a onclick="openPanel()">Profile</a>
    </div>
  </nav>

  <!-- DashBoard -->
  <section class="dashboard">
    <% String name = (String)session.getAttribute("name");
    String email=(String)session.getAttribute("email");
    long phone=(Long)session.getAttribute("phone");
    int id=(Integer)session.getAttribute("id");
    double balance=(Double)session.getAttribute("balance");
       if(name == null){ name = "User"; }
    %>
    <h1>Welcome, <%= name %> </h1>
    <p>Manage your banking activities with confidence and clarity.</p>

    <div class="card-container">
      <div class="card" onclick="location.href='withdraw.jsp'">
        💸
        <h3>Withdraw</h3>
      </div>
      <div class="card" onclick="location.href='deposit.jsp'">
        💰
        <h3>Deposit</h3>
      </div>
      <div class="card" onclick="location.href='viewaccount.jsp'">💳 <h3>View Account</h3></div>
      <div class="card" onclick="location.href='transfer.jsp'">🔁 <h3>Transfer</h3></div>
      <form id="historyForm" action="HistoryServlet" method="post" style="display:none;"></form>
      <div class="card" onclick="document.getElementById('historyForm').submit()">📜 <h3>Transaction History</h3></div>
    </div>
  </section>

  <!-- Footer -->
  <footer>
    © 2025 Pentagon Space Bank | Designed with Trust & Innovation
  </footer>
  
  
  <div id="profilePanel" class="side-panel">
    <span class="close-btn" onclick="closePanel()">&times;</span>
    
    <!-- Profile Header -->
  <div class="profile-header">
    <div class="profile-icon">👤</div>
    <h2>Profile</h2>
  </div>
    <p><strong>Name:</strong> <%= name %></p>
    <p><strong>ID:</strong> <%= id %></p>
    <p><strong>Email:</strong> <%= email %></p>
    <p><strong>Phone:</strong> <%= phone %></p>
    
    <form action="index.html" method="post">
        <button type="submit" class="logout-btn">Logout</button>
    </form>
</div>
  <script>
 
	  function openPanel() {
	    const panel = document.getElementById("profilePanel");
	    panel.style.width = "350px";
	    panel.classList.add("open");
	  }
	
	  function closePanel() {
	    const panel = document.getElementById("profilePanel");
	    panel.style.width = "0";
	    panel.classList.remove("open");
	  }
</script>

  

</body>
</html>
