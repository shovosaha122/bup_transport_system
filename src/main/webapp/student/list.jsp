<%@ page import="java.util.List" %>
<%@ page import="models.Student" %>

<%
    List<Student> list = (List<Student>) request.getAttribute("students");
    if (list == null) {
        list = java.util.Collections.emptyList();
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Student List</title>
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
        
        /* Container for controls (buttons + search) */
        .header-controls {
            width: 100%;
            max-width: 900px;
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
            background: rgba(0, 0, 0, 0.4); /* Darker header */
            color: #eaffe3;
            padding: 12px 15px;
            text-align: left;
            font-weight: 600;
            text-transform: uppercase;
            border-bottom: 1px solid rgba(255, 255, 255, 0.2);
            white-space: nowrap;
        }

        td {
            padding: 10px 15px;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            vertical-align: middle;
            color: #fff; /* White text for data rows */
            background: transparent;
            word-break: break-all;
        }
        
        td:nth-child(1), /* ID */
        td:nth-child(4), /* Department */
        td:nth-child(7) { /* Admission Year */
             white-space: nowrap;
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
        #studentSearch {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid rgba(255, 255, 255, 0.4);
            border-radius: 8px;
            box-sizing: border-box;
            font-size: 16px;
            background: rgba(255, 255, 255, 0.9);
            color: #333;
        }

        .no-records {
            text-align: center;
            padding: 40px;
            color: #eaffe3; /* Light text for dark background */
            font-style: italic;
            font-size: 1.2em;
            background: rgba(0, 0, 0, 0.4);
            border-radius: 8px;
            width: 100%;
            max-width: 900px;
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
<h2>Student List</h2>

<div class="header-controls">
    <div class="action-links">
        <a href="${pageContext.request.contextPath}/student?action=new" class="add-new-button">Add New Student</a>
        <a href="javascript:history.back()" class="back-button">Back</a>
    </div>

    <input type="text" id="studentSearch" onkeyup="filterTable()" placeholder="Filter students by ID, Name, or Department...">
</div>
<% if (list.isEmpty()) { %>
    <div class="no-records">
        No student records found.
    </div>
<% } else { %>

<table border="0" cellpadding="0" cellspacing="0" id="studentTable">
    <thead>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Student Pass</th>
            <th>Department</th>
            <th>Email</th>
            <th>Phone</th>
            <th>Admission Year</th>
            <th>Actions</th>
        </tr>
    </thead>
    <tbody>
        <% for(Student s : list){ %>
        <tr>
            <td><%= s.getStudent_id() %></td>
            <td><%= s.getName() %></td>
            <td><%= s.getStudent_pass() %></td>
            <td><%= s.getDepartment_id() %></td>
            <td><%= s.getEmail() %></td>
            <td><%= s.getPhone() %></td>
            <td><%= s.getAdmission_year() %></td>

            <td>
                <a href="${pageContext.request.contextPath}/student?action=edit&id=<%= s.getStudent_id() %>">Edit</a> |
                <a href="${pageContext.request.contextPath}/student?action=delete&id=<%= s.getStudent_id() %>" 
                    class="delete-link"
                    onclick="return confirm('Are you sure you want to delete student <%= s.getName() %>?');">Delete</a>
            </td>
        </tr>
        <% } %>
    </tbody>
</table>

<% } %>

<script>
    function filterTable() {
        // Get the search input value and convert to uppercase
        let input = document.getElementById("studentSearch");
        let filter = input.value.toUpperCase();
        
        // Get the table body rows
        let table = document.getElementById("studentTable");
        
        // Check if the table element exists before trying to access its children
        if (!table) return;

        let tbody = table.getElementsByTagName("tbody")[0]; 
        
        // Check if tbody exists and has rows
        if (!tbody || tbody.rows.length === 0) return;

        let tr = tbody.getElementsByTagName("tr");

        // Loop through all table rows
        for (let i = 0; i < tr.length; i++) {
            let tds = tr[i].getElementsByTagName("td");
            let rowContainsFilter = false;

            if (tds.length > 0) {
                // Check columns: 0 (ID), 1 (Name), and 3 (Department)
                if (tds[0].textContent.toUpperCase().indexOf(filter) > -1 ||
                    tds[1].textContent.toUpperCase().indexOf(filter) > -1 ||
                    tds[3].textContent.toUpperCase().indexOf(filter) > -1) 
                {
                    rowContainsFilter = true;
                }
            }

            // Show or hide the row
            if (rowContainsFilter) {
                tr[i].style.display = ""; // Show the row
            } else {
                tr[i].style.display = "none"; // Hide the row
            }
        }
    }
</script>
</div>
</body>
</html>