<%@ page session="true" %>
<%@ page import="java.util.List" %>
<%@ page import="models.Bus" %>
<%
    List<Bus> buses = (List<Bus>) request.getAttribute("buses");
    if (buses == null) {
        buses = java.util.Collections.emptyList();
    }
    // Get user role from session
    String userRole = (String) session.getAttribute("role");
    boolean isAdmin = "admin".equals(userRole);
%>
<!DOCTYPE html>
<html>
<head>
    <title>Bus List</title>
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
            color: #fff; /* Default text color is white for dark background */

            /* Admin Dashboard Background Gradient */
            background: linear-gradient(135deg, #003d2e 0%, #008f66 50%, #00c98d 100%);
            position: relative; /* Needed for the overlay */
        }
        
        /* Soft Dark Overlay for Text Readability/Aesthetic */
        body::before {
            content: "";
            position: fixed;
            top: 0; left: 0;
            width: 100%; height: 100%;
            background: rgba(0, 0, 0, 0.25);
            backdrop-filter: blur(3px);
            z-index: 0;
        }

        /* All content should be above the fixed overlay */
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
            color: #eaffe3; /* Light green/white color for title */
            margin-bottom: 20px;
            border-bottom: 3px solid #00c98d; /* Bright green underline */
            padding-bottom: 10px;
            width: 100%;
            text-align: center;
            text-shadow: 0 0 8px rgba(0, 255, 153, 0.5);
        }

        a {
            text-decoration: none;
            font-weight: bold;
            padding: 8px 15px;
            border-radius: 7px; /* Consistent border radius */
            transition: background-color 0.2s, box-shadow 0.2s;
        }

        .add-new-button {
            background-color: #00c98d; /* Bright green color from gradient */
            color: #003d2e; /* Dark green text */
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
            border-collapse: collapse;
            margin-top: 20px;
            
            /* Glass/Frosted effect */
            background: rgba(255, 255, 255, 0.15); 
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.25);
            border-radius: 12px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.4);
            overflow: hidden;
        }
        
        th {
            background: rgba(0, 0, 0, 0.4); /* Darker header */
            color: #eaffe3;
            padding: 12px;
            text-transform: uppercase;
            border-bottom: 1px solid rgba(255, 255, 255, 0.2);
        }

        tr:hover {
            background: rgba(255, 255, 255, 0.1); /* Subtle row hover */
        }

        td {
            padding: 10px;
            color: #fff;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            background: transparent;
        }
        
        td a {
            padding: 0;
            margin: 0 5px;
            font-weight: 500;
            background: none;
            color: #00c98d; /* Bright link color */
        }
        td a:hover {
             text-decoration: underline;
             background: none;
        }

        .delete-link {
            color: #ff6666; /* Softer red for dark background */
        }
        .delete-link:hover {
            color: #ff3333;
        }
        
        /* Message Box Styling */
        .message-box {
            background: #d4edda;
            color: #155724;
            padding: 15px;
            border: 1px solid #c3e6cb;
            border-radius: 8px;
            width: 100%;
            max-width: 800px;
            margin-bottom: 20px;
            text-align: center;
            font-weight: 600;
        }
        
        /* Search Input Styling */
        #busSearch {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid rgba(255, 255, 255, 0.4);
            border-radius: 8px;
            box-sizing: border-box;
            font-size: 16px;
            margin-top: 10px;
            background: rgba(255, 255, 255, 0.9);
            color: #333;
        }
        
        /* Container for controls (buttons + search) */
        .controls-container {
            width: 100%;
            max-width: 900px;
            display: flex;
            flex-direction: column;
            padding: 0 10px; /* Add slight padding for edge buffer */
        }

        /* END: ADMIN DASHBOARD STYLES APPLIED */
        /* ----------------------------------- */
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

<h2> Bus List </h2>

<div class="controls-container"> 
    <div style="display:flex; justify-content:space-between; margin-bottom: 15px;">
        <% if (isAdmin) { %>
            <a href="${pageContext.request.contextPath}/bus?action=new" class="add-new-button">Add New Bus</a>
        <% } %>
        <a href="javascript:history.back()" class="back-button">Back</a>
    </div>
    
    <input type="text" id="busSearch" onkeyup="filterTable()" placeholder="Filter by Number, Model, or License Plate...">
</div>

<table border="0" cellpadding="0" id="busTable">
    <thead>
        <tr>
            <th>ID</th><th>Number</th><th>Capacity</th><th>Model</th>
            <th>License</th><th>Purchase Date</th><th>Status</th>
            <% if (isAdmin) { %><th>Action</th><% } %> </tr>
    </thead>
    <tbody>
        <% if (!buses.isEmpty()) { %>
            <% for (Bus b : buses) { %>
                <tr class="data-row">
                    <td><%= b.getBus_id() %></td>
                    <td><%= b.getBus_number() %></td>
                    <td><%= b.getCapacity() %></td>
                    <td><%= b.getModel() %></td>
                    <td><%= b.getLicense_plate() %></td>
                    <td><%= b.getPurchase_date() %></td>
                    <td><%= b.getStatus() %></td>
                    
                    <% if (isAdmin) { %>
                        <td>
                            <a href="${pageContext.request.contextPath}/bus?action=edit&id=<%= b.getBus_id() %>">Edit</a> |
                            <a href="${pageContext.request.contextPath}/bus?action=delete&id=<%= b.getBus_id() %>" 
                                class="delete-link"
                                onclick="return confirm('Are you sure you want to delete bus <%= b.getBus_number() %>?');">Delete</a>
                        </td>
                    <% } %>
                </tr>
            <% } %>
        <% } else { %>
            <tr class="no-data-row">
                <td colspan="<%= isAdmin ? 8 : 7 %>" style="text-align: center; padding: 20px; color: #fff;">
                    No buses found in the database.
                </td>
            </tr>
        <% } %>
    </tbody>
</table>
</div>

<script>
    function filterTable() {
        let input = document.getElementById("busSearch");
        let filter = input.value.toUpperCase();
        let table = document.getElementById("busTable");
        
        let tbody = table.getElementsByTagName("tbody")[0]; 
        if (!tbody) return; 
        
        let tr = tbody.getElementsByTagName("tr");
        
        // Loop through all table rows in the body
        for (let i = 0; i < tr.length; i++) {
            let row = tr[i];
            
            // Skip the "No buses found" row if it exists
            if (row.classList.contains('no-data-row')) {
                row.style.display = "none";
                continue;
            }

            let tds = row.getElementsByTagName("td");
            let rowContainsFilter = false;

            // Check if the row has enough columns for data (at least 7 visible columns)
            if (tds.length >= 7) { 
                // Check Bus Number (1), Model (3), and License Plate (4)
                if (tds[1].textContent.toUpperCase().indexOf(filter) > -1 || 
                    tds[3].textContent.toUpperCase().indexOf(filter) > -1 || 
                    tds[4].textContent.toUpperCase().indexOf(filter) > -1)  
                {
                    rowContainsFilter = true;
                }
            }

            // Show or hide the row
            if (rowContainsFilter) {
                row.style.display = ""; 
            } else {
                row.style.display = "none"; 
            }
        }
        
        // Update visibility of "No buses found" row after filter runs
        let noDataRow = table.querySelector('.no-data-row');
        if (noDataRow) {
             noDataRow.style.display = "none"; 
        }
    }
</script>

</body>
</html>