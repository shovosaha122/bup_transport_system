<%@ page session="true" %>
<%
    // BLOCK admin & unauthenticated users
    String role = (String) session.getAttribute("role");
    if (role == null || "admin".equals(role)) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>User Dashboard - BUP Transport</title>

<style>

    /* ----------------------------- */
    /*          BACKGROUND           */
    /* ----------------------------- */

    body {
        margin: 0;
        padding: 0;
        font-family: 'Segoe UI', Tahoma, sans-serif;

        background: linear-gradient(135deg, #003d2e 0%, #008f66 50%, #00c98d 100%);
        min-height: 100vh;
        color: #fff;
    }

    body::before {
        content: "";
        position: fixed;
        top: 0; left: 0;
        width: 100%; height: 100%;
        background: rgba(0, 0, 0, 0.25);
        backdrop-filter: blur(3px);
        z-index: 0;
    }

    /* ----------------------------- */
    /*             TOP BAR           */
    /* ----------------------------- */

    .topbar {
        position: relative;
        z-index: 2;
        width: 100%;
        background: rgba(0, 0, 0, 0.35);
        backdrop-filter: blur(8px);
        padding: 15px 30px;

        display: flex;
        align-items: center;
        justify-content: space-between;
        border-bottom: 1px solid rgba(255,255,255,0.2);
    }

    .top-logo {
        height: 55px;
        filter: drop-shadow(0 0 5px rgba(255,255,255,0.8));
    }

    .right {
        display: flex;
        align-items: center;
        gap: 15px;
        font-size: 18px;
    }

    .logout-btn {
        background: #ff4d4d;
        padding: 8px 15px;
        border-radius: 7px;
        text-decoration: none;
        color: white;
        font-weight: bold;
        transition: 0.25s;
    }

    .logout-btn:hover {
        background: #ff3333;
    }

    /* ----------------------------- */
    /*         MIDDLE SECTION        */
    /* ----------------------------- */

    .dashboard-container {
        position: relative;
        z-index: 2;
        padding: 40px;
        text-align: center;
    }

    .admin-info-box {
        background: rgba(255, 255, 255, 0.15);
        padding: 25px;
        width: 350px;
        margin: 0 auto 40px auto;
        border-radius: 12px;
        backdrop-filter: blur(10px);
        border: 1px solid rgba(255,255,255,0.25);
        box-shadow: 0 8px 25px rgba(0,0,0,0.25);
    }

    .admin-info-box h3 {
        margin-top: 0;
        color: #e6fff9;
    }

    /* ----------------------------- */
    /*             GRID              */
    /* ----------------------------- */

    .grid {
        margin-top: 20px;
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
        gap: 25px;
        padding: 0 40px;
    }

    .card {
        display: flex;
        justify-content: center;
        align-items: center;
        height: 130px;

        background: rgba(255, 255, 255, 0.18);
        border-radius: 15px;
        text-decoration: none;
        color: white;
        font-size: 20px;
        font-weight: bold;

        border: 1px solid rgba(255,255,255,0.25);
        backdrop-filter: blur(12px);
        box-shadow: 0 8px 25px rgba(0,0,0,0.25);

        transition: transform 0.25s, box-shadow 0.25s, background 0.25s;
    }

    .card:hover {
        transform: translateY(-8px);
        box-shadow: 0 15px 35px rgba(0,255,170,0.4);
        background: rgba(255, 255, 255, 0.30);
    }

</style>

</head>

<body>

<div class="topbar">
    <img src="../bup_logo.png" class="top-logo">

    <h2>User Dashboard</h2>

    <div class="right">
        <span><%= session.getAttribute("user_name") %></span>
        <a href="<%= request.getContextPath() %>/logout" class="logout-btn">Logout</a>
    </div>
</div>

<div class="dashboard-container">

    <div class="admin-info-box">
        <h3>Your Profile</h3>
        <p><strong>ID:</strong> <%= session.getAttribute("user_id") %></p>
        <p><strong>Name:</strong> <%= session.getAttribute("user_name") %></p>
        <p><strong>Email:</strong> <%= session.getAttribute("email") %></p>
        <p><strong>Phone:</strong> <%= session.getAttribute("phone") %></p>
    </div>

    <h3>Available Information</h3>

    <div class="grid">
        <a href="<%=request.getContextPath()%>/bus" class="card"><h4>Bus</h4></a>
        <a href="<%=request.getContextPath()%>/route" class="card"><h4>Route</h4></a>
        <a href="<%=request.getContextPath()%>/schedule" class="card"><h4>Schedule</h4></a>
        <a href="<%=request.getContextPath()%>/feedback" class="card"><h4>Give Feedback</h4></a>
    </div>

</div>

</body>
</html>
