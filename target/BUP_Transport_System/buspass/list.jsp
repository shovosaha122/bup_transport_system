<%@ page import="java.util.List" %>
<%@ page import="models.BusPass" %>

<%
    List<BusPass> list = (List<BusPass>) request.getAttribute("passes");
    if (list == null) {
        list = java.util.Collections.emptyList();
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Bus Pass List</title>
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

        /* Wrapper for all content (above fixed overlay) */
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
            max-width: 900px;
            text-align: center;
            text-shadow: 0 0 8px rgba(0, 255, 153, 0.5);
        }

        /* NEW/CORRECTED: Container for Action Links and Search */
        .header-controls {
            width: 100%;
            max-width: 900px;
            margin-bottom: 10px;
            display: flex;
            flex-direction: column; 
            padding: 0 10px; /* Added padding for edge buffer */
        }
        
        .action-links {
            display: flex;
            justify-content: space-between;
            margin-bottom: 15px; /* Increased space between links and search input */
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
            max-width: 900px;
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

        /* Search Input Styling */
        #passSearch {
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
<h2>Bus Pass List</h2>

<div class="header-controls">
    <div class="action-links">
        <a href="${pageContext.request.contextPath}/buspass?action=new" class="add-new-button">Add New Pass</a>
        <a href="javascript:history.back()" class="back-button">Back</a>
    </div>
    
    <input type="text" id="passSearch" onkeyup="filterTable()" placeholder="Filter by Pass ID, Type, or User ID...">
</div>
<table id="passTable">
    <thead>
        <tr>
            <th>ID</th>
            <th>Type</th>
            <th>Issue</th>
            <th>Expiry</th>
            <th>Student</th>
            <th>Staff</th>
            <th>Faculty</th>
            <th>Actions</th>
        </tr>
    </thead>
    <tbody>
        <% if (!list.isEmpty()) { %>
            <% for(BusPass p : list){ %>
            <tr class="data-row">
                <td><%= p.getPass_id() %></td>
                <td><%= p.getPass_type() %></td>
                <td><%= p.getIssue_date() %></td>
                <td><%= p.getExpiry_date() %></td>
                <td><%= p.getStudent_id() %></td>
                <td><%= p.getStaff_id() %></td>
                <td><%= p.getFaculty_id() %></td>

                <td>
                    <a href="${pageContext.request.contextPath}/buspass?action=edit&id=<%= p.getPass_id() %>">Edit</a> |
                    <a href="${pageContext.request.contextPath}/buspass?action=delete&id=<%= p.getPass_id() %>" class="delete-link" onclick="return confirm('Are you sure you want to delete this Bus Pass?');">Delete</a>
                </td>
            </tr>
            <% } %>
        <% } else { %>
            <tr class="no-data-row">
                <td colspan="8" style="text-align: center; padding: 20px; color: #fff;">
                    No bus passes found.
                </td>
            </tr>
        <% } %>
    </tbody>
</table>

<script>
    function filterTable() {
        let input = document.getElementById("passSearch");
        let filter = input.value.toUpperCase();
        let table = document.getElementById("passTable");
        
        let tbody = table.getElementsByTagName("tbody")[0]; 
        if (!tbody) return; 
        
        let tr = tbody.getElementsByTagName("tr");
        
        // Loop through all table rows in the body
        for (let i = 0; i < tr.length; i++) {
            let row = tr[i];
            
            // Skip the "No bus passes found" row
            if (row.classList.contains('no-data-row')) {
                row.style.display = "none";
                continue;
            }

            let tds = row.getElementsByTagName("td");
            let rowContainsFilter = false;

            // Ensure the row is a full data row (tds.length should be 8, including action column if present)
            if (tds.length >= 7) { 
                // Check columns: 0 (Pass ID), 1 (Pass Type), 4 (Student ID), 5 (Staff ID), 6 (Faculty ID)
                if (tds[0].textContent.toUpperCase().indexOf(filter) > -1 ||    // Pass ID
                    tds[1].textContent.toUpperCase().indexOf(filter) > -1 ||    // Pass Type
                    tds[4].textContent.toUpperCase().indexOf(filter) > -1 ||    // Student ID
                    tds[5].textContent.toUpperCase().indexOf(filter) > -1 ||    // Staff ID
                    tds[6].textContent.toUpperCase().indexOf(filter) > -1)      // Faculty ID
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
        
        // Final check to hide the 'No data' row if it exists
        let noDataRow = table.querySelector('.no-data-row');
        if (noDataRow) {
             noDataRow.style.display = "none";
        }
    }
</script>
</div>
</body>
</html>