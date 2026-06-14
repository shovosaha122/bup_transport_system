<%@ page import="java.util.List" %>
<%@ page import="models.Feedback" %>

<%
    List<Feedback> list = (List<Feedback>) request.getAttribute("feedbacks");
    if (list == null) {
        list = java.util.Collections.emptyList();
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Feedback List</title>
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
        
        .action-links {
            width: 100%;
            max-width: 900px;
            display: flex;
            justify-content: flex-end; /* Align back button to the right */
            margin-bottom: 20px;
        }

        a {
            text-decoration: none;
            transition: background-color 0.3s;
            font-weight: bold;
            padding: 10px 15px;
            border-radius: 7px;
            display: inline-block;
        }
        
        /* Removed .add-new-button styling as it is not used */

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
        }

        td {
            padding: 10px 15px;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            vertical-align: top;
            color: #fff; /* White text for data rows */
            background: transparent;
        }

        tr:hover {
            background-color: rgba(255, 255, 255, 0.1);
        }

        /* Removed link styling as there are no action links */
        /* Removed .delete-link styling as there are no delete links */

        /* Added specific style for long comments column for readability */
        .comments-cell {
            max-width: 250px;
            word-wrap: break-word; /* Ensure long text wraps */
        }
        
        /* ------------------------------------- */
        /* END: ADMIN DASHBOARD STYLES APPLIED */
        /* ------------------------------------- */

    </style>
    <title>Feedback List</title>
</head>
<body>
<div class="content-wrapper">

<h2>Feedback List</h2>

<div class="action-links">
    <a href="javascript:history.back()" class="back-button">Back</a>
</div>

<table border="0" cellpadding="0" cellspacing="0">
    <thead>
        <tr>
            <th>ID</th>
            <th>Bus</th>
            <th>User Type</th>
            <th>User ID</th>
            <th>Date</th>
            <th>Rating</th>
            <th>Comments</th>
        </tr>
    </thead>
    <tbody>
        <% if (list != null && !list.isEmpty()) { %>
            <% for(Feedback f : list){ %>
            <tr>
                <td><%= f.getFeedback_id() %></td>
                <td><%= f.getBus_id() %></td>
                <td><%= f.getUser_type() %></td>
                <td><%= f.getUser_id() %></td>
                <td><%= f.getFeedback_date() %></td>
                <td><%= f.getRating() %></td>
                <td class="comments-cell"><%= f.getComments() %></td>
            </tr>
            <% } %>
        <% } else { %>
            <tr>
                <td colspan="7" style="text-align: center; padding: 20px; color: #fff;">
                    No feedback records found.
                </td>
            </tr>
        <% } %>
    </tbody>
</table>
</div>
</body>
</html>