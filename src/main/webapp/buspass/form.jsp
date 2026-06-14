<%@ page import="models.BusPass" %>

<%
    BusPass pass = (BusPass) request.getAttribute("pass");
    boolean edit = (pass != null);
%>

<!DOCTYPE html>
<html>
<head>
    <title><%= edit ? "Edit Bus Pass" : "Add New Bus Pass" %></title>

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
        
        /* Ensure all content is above the fixed overlay */
        * {
            position: relative;
            z-index: 1;
        }

        h2 {
            color: #eaffe3; /* Light green/white color for title */
            margin-bottom: 20px;
            border-bottom: 3px solid #00c98d; /* Bright green underline */
            padding-bottom: 10px;
            width: 100%;
            max-width: 450px; /* Consistent form width */
            text-align: center;
            text-shadow: 0 0 8px rgba(0, 255, 153, 0.5);
        }

        form {
            /* Glass/Frosted effect */
            background: rgba(255, 255, 255, 0.15); 
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.25);
            padding: 25px;
            width: 100%;
            max-width: 450px;
            border-radius: 12px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.4);
            color: #fff; /* Form text white */
        }
        
        label {
            font-weight: bold;
            margin-top: 10px;
            display: block;
            color: #eaffe3; /* Light green label */
        }

        input, select {
            width: 100%;
            padding: 10px;
            margin-top: 6px;
            margin-bottom: 15px;
            border-radius: 4px;
            border: 1px solid #ccc;
            
            /* Inputs should be light for usability */
            background-color: #f8f9fa; 
            color: #333;
            transition: border-color 0.3s;
        }
        
        input:focus, select:focus {
            border-color: #00c98d;
            box-shadow: 0 0 0 0.2rem rgba(0, 201, 141, 0.25);
            outline: none;
        }

        button {
            width: 100%;
            background: #00c98d; /* Bright green color */
            color: #003d2e; /* Dark text */
            padding: 12px;
            border: none;
            border-radius: 7px;
            font-size: 17px;
            font-weight: bold;
            cursor: pointer;
            transition: background-color 0.3s, box-shadow 0.3s;
        }
        
        button:hover {
            background-color: #00e09d;
            box-shadow: 0 4px 10px rgba(0, 201, 141, 0.4);
        }

        /* Back Button Container (updated to match new width) */
        .back-button-container {
            width: 100%;
            max-width: 450px; /* Match form width */
            display: flex;
            justify-content: flex-start;
            margin-bottom: 15px;
        }

        /* Back Button Styling (moved from inline to class for consistency) */
        .back-button {
            display: inline-block;
            color: white; 
            background-color: #6c757d; 
            padding: 10px 15px; 
            text-decoration: none; 
            border-radius: 7px;
            font-weight: bold;
            transition: background-color 0.3s ease;
        }
        
        .back-button:hover {
            background-color: #5a6268;
        }
        
        /* ------------------------------------- */
        /* END: ADMIN DASHBOARD STYLES APPLIED */
        /* ------------------------------------- */
    </style>
</head>

<body>

<h2><%= edit ? "Edit Bus Pass" : "Add New Bus Pass" %></h2>

<div class="back-button-container">
    <a href="javascript:history.back()" class="back-button">
        Back
    </a>
</div>
<form method="post" action="${pageContext.request.contextPath}/buspass">

    <% if (edit) { %>
        <input type="hidden" name="pass_id" value="<%= pass.getPass_id() %>">
    <% } %>

    <label for="pass_type">Pass Type:</label>
    <select name="pass_type" id="pass_type">
        <option value="Monthly" <%= edit && "Monthly".equals(pass.getPass_type()) ? "selected" : "" %>>Monthly</option>
        <option value="Semester" <%= edit && "Semester".equals(pass.getPass_type()) ? "selected" : "" %>>Semester</option>
        <option value="Yearly" <%= edit && "Yearly".equals(pass.getPass_type()) ? "selected" : "" %>>Yearly</option>
    </select>

    <label for="issue_date">Issue Date:</label>
    <input type="date" name="issue_date" id="issue_date" value="<%= edit ? pass.getIssue_date() : "" %>">

    <label for="expiry_date">Expiry Date:</label>
    <input type="date" name="expiry_date" id="expiry_date" value="<%= edit ? pass.getExpiry_date() : "" %>">

    <label for="student_id">Student ID:</label>
    <input type="text" name="student_id" id="student_id" value="<%= edit ? pass.getStudent_id() : "" %>">

    <label for="staff_id">Staff ID:</label>
    <input type="text" name="staff_id" id="staff_id" value="<%= edit ? pass.getStaff_id() : "" %>">

    <label for="faculty_id">Faculty ID:</label>
    <input type="text" name="faculty_id" id="faculty_id" value="<%= edit ? pass.getFaculty_id() : "" %>">

    <button type="submit">Submit</button>

</form>

</body>
</html>