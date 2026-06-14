<%@ page session="true" %>
<%@ page import="javax.servlet.http.*" %>

<%
if (session.getAttribute("role") == null || !"admin".equals(session.getAttribute("role"))) {
    response.sendRedirect("../login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard - BUP Transport System</title>

<style>

    /* ----------------------------- */
    /* GLOBAL STYLING          */
    /* ----------------------------- */

    body {
        margin: 0;
        padding: 0;
        font-family: 'Segoe UI', Tahoma, sans-serif;

        background: linear-gradient(135deg, #003d2e 0%, #008f66 50%, #00c98d 100%);
        min-height: 100vh;
        color: #fff;
    }

    /* Soft Green Overlay */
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
    /* TOP BAR             */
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
    
    .topbar h2 {
        margin: 0 20px;
        flex-grow: 1; 
        text-align: center;
        min-width: 0; 
        overflow: hidden;
        white-space: nowrap; 
        text-overflow: ellipsis;
    }

    .top-logo {
        height: 55px;
        filter: drop-shadow(0 0 5px rgba(255,255,255,0.8));
        flex-shrink: 0;
    }

    .right {
        display: flex;
        align-items: center;
        gap: 15px;
        font-size: 18px;
        flex-shrink: 0;
    }

    .logout-btn {
        background: #ff4d4d;
        padding: 8px 15px;
        border-radius: 7px;
        text-decoration: none;
        color: white;
        font-weight: bold;
        transition: 0.25s;
        flex-shrink: 0;
    }
    .logout-btn:hover {
        background: #ff3333;
    }

    /* ----------------------------- */
    /* DASHBOARD CONTENT        */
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
    /* GRID                */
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

        transition: transform 0.25s, box-shadow 0.25s;
    }

    .card:hover {
        transform: translateY(-8px);
        box-shadow: 0 15px 35px rgba(0,255,170,0.4);
        background: rgba(255, 255, 255, 0.30);
    }
    
    @media (max-width: 768px) {
        .topbar {
            flex-wrap: wrap; 
            padding: 15px;
            gap: 10px;
        }
        .topbar h2 {
            order: 3;
            width: 100%;
            margin: 0;
            text-align: left;
        }
        .right {
            order: 2;
        }
        .top-logo {
            order: 1;
        }
    }


</style>
</head>


<body>

<div class="topbar">
    <img src="../bup_logo.png" class="top-logo">
    <h2>Admin Dashboard</h2>

    <div class="right">
        <span><%= session.getAttribute("admin_name") %></span>
        <a href="<%=request.getContextPath()%>/logout" class="logout-btn">Logout</a>
    </div>
</div>

<div class="dashboard-container">

    <div class="admin-info-box">
        <h3>Admin Profile</h3>
        <p><strong>ID:</strong> <%= session.getAttribute("admin_id") %></p>
        <p><strong>Name:</strong> <%= session.getAttribute("admin_name") %></p>
        <p><strong>Email:</strong> <%= session.getAttribute("admin_email") %></p>
        <p><strong>Phone:</strong> <%= session.getAttribute("admin_phone") %></p>
    </div>

    <h3 style="color:#eaffe3; text-shadow:0 0 10px rgba(0,255,153,0.5);">Manage System</h3>

    <div class="grid">

        <a href="${pageContext.request.contextPath}/bus" class="card"><h4>Bus</h4></a>
        <a href="${pageContext.request.contextPath}/route" class="card"><h4>Route</h4></a>
        <a href="${pageContext.request.contextPath}/driver" class="card"><h4>Driver</h4></a>
        <a href="${pageContext.request.contextPath}/schedule" class="card"><h4>Schedule</h4></a>
        <a href="${pageContext.request.contextPath}/maintenance" class="card"><h4>Maintenance</h4></a>
        <a href="${pageContext.request.contextPath}/faculty" class="card"><h4>Faculty</h4></a>
        <a href="${pageContext.request.contextPath}/staff" class="card"><h4>Staff</h4></a>
        <a href="${pageContext.request.contextPath}/student" class="card"><h4>Student</h4></a>
        <a href="${pageContext.request.contextPath}/admin/feedback" class="card"><h4>Feedback</h4></a>
        <a href="${pageContext.request.contextPath}/buspass" class="card"><h4>Bus Pass</h4></a>

    </div>

</div>
</body>
</html>