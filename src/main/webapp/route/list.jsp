<%@ page import="java.util.List" %>
<%@ page import="models.Route" %>
<%@ page import="models.Bus" %>
<%@ page import="models.Schedule" %>

<%
    List<Route> routes = (List<Route>) request.getAttribute("routes");
    if (routes == null) {
        routes = java.util.Collections.emptyList();
    }
    // Get user role from session
    String userRole = (String) session.getAttribute("role"); 
    boolean isAdmin = "admin".equals(userRole);
%>

<!DOCTYPE html>
<html>
<head>
    <title>Route List</title>
    <style>
        /* ------------------------------------- */
        /* START: ADMIN DASHBOARD STYLES APPLIED */
        /* ------------------------------------- */

        body {
            font-family: 'Segoe UI', Tahoma, sans-serif;
            margin: 0;
            padding: 0;
            display: flex;
            flex-direction: column;
            align-items: center;
            min-height: 100vh;
            color: #fff; 

            /* Admin Dashboard Background Gradient */
            background: linear-gradient(135deg, #003d2e 0%, #008f66 50%, #00c98d 100%);
            position: relative; 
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

        .content-wrapper {
            position: relative;
            z-index: 1;
            padding: 20px;
            width: 100%;
            max-width: 950px;
            display: flex;
            flex-direction: column;
            align-items: center;
        }

        h2 {
            color: #eaffe3; 
            margin-bottom: 20px;
            border-bottom: 3px solid #00c98d; 
            padding-bottom: 10px;
            width: 100%;
            max-width: 900px;
            text-align: center;
            text-shadow: 0 0 8px rgba(0, 255, 153, 0.5);
        }
        
        .header-controls {
            width: 100%;
            max-width: 900px;
            margin-bottom: 10px;
            display: flex;
            flex-direction: column;
            padding: 0 10px; 
        }

        .action-links {
            width: 100%;
            display: flex;
            justify-content: space-between;
            margin-bottom: 15px; 
        }

        a {
            text-decoration: none;
            transition: background-color 0.3s;
            font-weight: bold;
            padding: 10px 15px;
            border-radius: 7px; 
            display: inline-block;
        }
        
        .add-new-button {
            background-color: #00c98d; 
            color: #003d2e; 
        }

        .add-new-button:hover {
            background-color: #00e09d;
            box-shadow: 0 4px 10px rgba(0, 201, 141, 0.4);
        }

        .back-button {
            background-color: #6c757d;
            color: white;
        }

        .back-button:hover {
            background-color: #5a6268;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.2);
        }

        table {
            width: 100%;
            max-width: 900px;
            border-collapse: collapse;
            margin-top: 10px;
            
            /* Glass/Frosted effect */
            background: rgba(255, 255, 255, 0.15); 
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.25);
            border-radius: 12px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.4);
            overflow: hidden;
        }

        th {
            background: rgba(0, 0, 0, 0.4); 
            color: #eaffe3;
            padding: 12px 15px;
            text-align: left;
            font-weight: 600;
            text-transform: uppercase;
            border-bottom: 1px solid rgba(255, 255, 255, 0.2);
        }

        td {
            padding: 10px 15px;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            vertical-align: middle;
            color: #fff; 
            background: transparent;
        }

        tr:hover {
            background-color: rgba(255, 255, 255, 0.1);
        }

        td a {
            padding: 0;
            margin: 0 5px;
            font-weight: 500;
            background: none;
            color: #00c98d; 
        }

        td a:hover {
             text-decoration: underline;
             background: none;
        }

        .delete-link {
            color: #ff6666; 
        }
        .delete-link:hover {
            color: #ff3333;
        }
        
        #routeSearch {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid rgba(255, 255, 255, 0.4);
            border-radius: 8px;
            box-sizing: border-box;
            font-size: 16px;
            background: rgba(255, 255, 255, 0.9);
            color: #333;
        }
        
        /* ------------------------------------- */
        /* END: ADMIN DASHBOARD STYLES APPLIED */
        /* ------------------------------------- */
    </style>
</head>
<body>
<div class="content-wrapper">
<%
    String message = (String) session.getAttribute("message");
    if (message != null) {
%>
    <div class="message-box">
        <%= message %>
    </div>
<%
        session.removeAttribute("message");
    }
%>
<h2>Route List</h2>

<div class="header-controls">
    <div class="action-links">
        <% if (isAdmin) { %>
            <a href="${pageContext.request.contextPath}/route?action=new"class="add-new-button">Add New Route</a>
        <% } %>
        <a href="javascript:history.back()" class="back-button" style="margin-left: <%= isAdmin ? "0" : "auto" %>;">Back</a>
    </div>
    
    <input type="text" id="routeSearch" onkeyup="filterTable()" placeholder="Filter by ID, Name, or Location...">
</div>

<table border="0" cellpadding="0" cellspacing="0" id="routeTable">
    <thead>
        <tr>
            <th>ID</th><th>Name</th><th>Start Location</th>
            <th>End Location</th><th>Distance (km)</th>
            <% if (isAdmin) { %><th>Actions</th><% } %>
        </tr>
    </thead>
    <tbody>
        <% if (!routes.isEmpty()) { %>
            <% for(Route r : routes){ %>
            <tr class="data-row">
                <td><%= r.getRoute_id() %></td>
                <td><%= r.getRoute_name() %></td>
                <td><%= r.getStart_location() %></td>
                <td><%= r.getEnd_location() %></td>
                <td><%= r.getDistance_km() %></td>
                
                <% if (isAdmin) { %>
                    <td>
                        <a href="${pageContext.request.contextPath}/route?action=edit&id=<%= r.getRoute_id() %>">Edit</a> |
                        <a href="${pageContext.request.contextPath}/route?action=delete&id=<%= r.getRoute_id() %>" 
                            class="delete-link" 
                            onclick="return confirm('Are you sure you want to delete route <%= r.getRoute_name() %>?');">Delete</a>
                    </td>
                <% } %>
            </tr>
            <% } %>
        <% } else { %>
            <tr class="no-data-row">
                <td colspan="<%= isAdmin ? 6 : 5 %>" style="text-align: center; padding: 20px; color: #fff;">
                    No routes found.
                </td>
            </tr>
        <% } %>
    </tbody>
</table>

<script>
    function filterTable() {
        let input = document.getElementById("routeSearch");
        let filter = input.value.toUpperCase();
        let table = document.getElementById("routeTable");
        
        let tbody = table.getElementsByTagName("tbody")[0]; 
        if (!tbody) return; 
        
        let tr = tbody.getElementsByTagName("tr");
        
        for (let i = 0; i < tr.length; i++) {
            let row = tr[i];
            
            if (row.classList.contains('no-data-row')) {
                row.style.display = "none";
                continue;
            }

            let tds = row.getElementsByTagName("td");
            let rowContainsFilter = false;

            // Check columns: 0 (ID), 1 (Name), 2 (Start Location), 3 (End Location)
            if (tds[0].textContent.toUpperCase().indexOf(filter) > -1 ||   
                tds[1].textContent.toUpperCase().indexOf(filter) > -1 ||   
                tds[2].textContent.toUpperCase().indexOf(filter) > -1 ||   
                tds[3].textContent.toUpperCase().indexOf(filter) > -1)     
            {
                rowContainsFilter = true;
            }

            if (rowContainsFilter) {
                row.style.display = ""; 
            } else {
                row.style.display = "none"; 
            }
        }
        
        let noDataRow = table.querySelector('.no-data-row');
        if (noDataRow) {
             noDataRow.style.display = "none";
        }
    }
</script>
</div>
</body>
</html>