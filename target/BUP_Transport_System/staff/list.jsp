<%@ page import="java.util.List" %>
<%@ page import="models.Staff" %>

<%
    List<Staff> list = (List<Staff>) request.getAttribute("staffs");
    if (list == null) {
        list = java.util.Collections.emptyList();
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Staff List</title>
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
            position: relative; 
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

        /* Wrapper for all content (above fixed overlay) */
        .content-wrapper {
            position: relative;
            z-index: 1;
            padding: 20px;
            width: 100%;
            max-width: 1050px; /* Increased max width for more columns */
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
            max-width: 1000px;
            text-align: center;
            text-shadow: 0 0 8px rgba(0, 255, 153, 0.5);
        }
        
        /* Container for controls (buttons + search) */
        .header-controls {
            width: 100%;
            max-width: 1000px;
            margin-bottom: 10px;
            display: flex;
            flex-direction: column;
            padding: 0 10px; /* Added padding for edge buffer */
        }

        .action-links {
            width: 100%;
            display: flex;
            justify-content: space-between;
            margin-bottom: 15px; /* Increased margin */
        }

        a {
            text-decoration: none;
            transition: background-color 0.3s;
            font-weight: bold;
            padding: 10px 15px;
            border-radius: 7px; /* Consistent border radius */
            display: inline-block;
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
            max-width: 1000px;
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
            background: rgba(0, 0, 0, 0.4); /* Darker header */
            color: #eaffe3;
            padding: 12px 15px;
            text-align: left;
            font-weight: 600;
            text-transform: uppercase;
            border-bottom: 1px solid rgba(255, 255, 255, 0.2);
            white-space: nowrap; /* Prevent column headers from wrapping */
        }

        td {
            padding: 10px 15px;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            vertical-align: middle;
            color: #fff; /* White text for data rows */
            background: transparent;
            white-space: nowrap; /* Prevent data cells from wrapping */
        }

        /* Styling for columns that can have longer content */
        td:nth-child(2), /* Name */
        td:nth-child(6), /* Email */
        td:nth-child(7) { /* Phone */
            white-space: normal;
            word-break: break-all;
        }

        /* Reduced width for ID columns */
        td:nth-child(1), /* ID */
        td:nth-child(3), /* Staff Pass */
        td:nth-child(4) { /* Dept */
            width: 80px; 
        }

        /* Removed alternating row background */
        tr:nth-child(even) {
            background-color: transparent;
        }

        tr:hover {
            background-color: rgba(255, 255, 255, 0.1);
        }

        td a {
            padding: 0;
            margin: 0 5px;
            font-weight: 500;
            background: none;
            color: #00c98d; /* Bright link color */
            white-space: nowrap;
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
        
        /* Search Input Styling */
        #staffSearch {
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
<h2>Staff List</h2>

<div class="header-controls">
    <div class="action-links">
        <a href="${pageContext.request.contextPath}/staff?action=new"class="add-new-button">Add New Staff</a>
        <a href="javascript:history.back()" class="back-button">Back</a>
    </div>

    <input type="text" id="staffSearch" onkeyup="filterTable()" placeholder="Filter by ID, Name, Department, or Designation...">
</div>
<table border="0" cellpadding="0" cellspacing="0" id="staffTable">
    <thead>
        <tr>
            <th>ID</th><th>Name</th> <th>Staff Pass</th><th>Dept</th><th>Designation</th>
            <th>Email</th><th>Phone</th><th>Join Date</th>
            <th>Actions</th>
        </tr>
    </thead>
    <tbody>
        <% if (!list.isEmpty()) { %>
            <% for(Staff s : list){ %>
            <tr class="data-row">
                <td><%= s.getStaff_id() %></td>
                <td><%= s.getName() %></td>
                <td><%= s.getStaff_pass() %></td>
                <td><%= s.getDepartment_id() %></td>
                <td><%= s.getDesignation() %></td>
                <td><%= s.getEmail() %></td>
                <td><%= s.getPhone() %></td>
                <td><%= s.getJoin_date() %></td>

                <td>
                    <a href="${pageContext.request.contextPath}/staff?action=edit&id=<%= s.getStaff_id() %>">Edit</a> |
                    <a href="${pageContext.request.contextPath}/staff?action=delete&id=<%= s.getStaff_id() %>" 
                        class="delete-link"
                        onclick="return confirm('Are you sure you want to delete staff member <%= s.getName() %>?');">Delete</a>
                </td>
            </tr>
            <% } %>
        <% } else { %>
            <tr class="no-data-row">
                <td colspan="9" style="text-align: center; padding: 20px; color: #fff;">
                    No staff records found.
                </td>
            </tr>
        <% } %>
    </tbody>
</table>

<script>
    function filterTable() {
        let input = document.getElementById("staffSearch");
        let filter = input.value.toUpperCase();
        let table = document.getElementById("staffTable");
        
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

            if (tds.length === 9) {
                // Check columns: 0 (ID), 1 (Name), 3 (Dept), 4 (Designation)
                if (tds[0].textContent.toUpperCase().indexOf(filter) > -1 ||   
                    tds[1].textContent.toUpperCase().indexOf(filter) > -1 ||   
                    tds[3].textContent.toUpperCase().indexOf(filter) > -1 ||   
                    tds[4].textContent.toUpperCase().indexOf(filter) > -1)     
                {
                    rowContainsFilter = true;
                }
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