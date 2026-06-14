<%@ page import="models.Feedback" %>

<%
    Feedback f = (Feedback) request.getAttribute("feedback");
    boolean edit = (f != null);
%>

<!DOCTYPE html>
<html>
<head>
    <title>Feedback Form</title>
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
            margin-bottom: 25px;
            border-bottom: 3px solid #00c98d; /* Bright green underline */
            padding-bottom: 10px;
            font-weight: 500;
            text-align: center;
            width: 100%;
            max-width: 450px;
            text-shadow: 0 0 8px rgba(0, 255, 153, 0.5);
        }

        .container {
            width: 100%;
            max-width: 450px; /* Consistent form width */
        }

        /* Back Button Styling */
        .back-button-container {
            display: flex;
            justify-content: flex-start;
            margin-bottom: 15px;
        }

        .back-button {
            display: inline-block;
            background-color: #6c757d; /* Gray color */
            color: white;
            padding: 8px 15px;
            border-radius: 7px; /* Consistent radius */
            text-decoration: none;
            font-weight: 500;
            transition: background-color 0.2s ease;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
        }

        .back-button:hover {
            background-color: #5a6268;
        }

        /* Form Container (Glass Effect) */
        form {
            /* Glass/Frosted effect */
            background: rgba(255, 255, 255, 0.15); 
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.25);
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.4);
            color: #fff; /* Form text white */
        }

        /* Input Grouping */
        .form-group {
            margin-bottom: 20px;
        }

        /* Labels */
        label {
            display: block;
            margin-bottom: 5px;
            font-weight: 600;
            color: #eaffe3; /* Light green label */
            font-size: 15px;
        }

        /* Inputs, Select, Textarea */
        input[type="text"],
        input[type="number"],
        input[type="date"],
        select,
        textarea {
            width: 100%;
            padding: 10px 12px;
            border: 1px solid #ccc;
            border-radius: 5px;
            box-sizing: border-box;
            font-size: 16px;
            
            /* Inputs should be light for usability */
            background-color: #f8f9fa; 
            color: #333;
            transition: border-color 0.3s;
        }

        input:focus,
        select:focus,
        textarea:focus {
            border-color: #00c98d;
            box-shadow: 0 0 0 0.2rem rgba(0, 201, 141, 0.25);
            outline: none;
        }

        select {
            height: 42px; 
        }

        textarea {
            resize: vertical;
            min-height: 120px;
        }

        /* Submit Button */
        button[type="submit"] {
            background-color: #00c98d; /* Bright green color */
            color: #003d2e; /* Dark text */
            padding: 12px 20px;
            border: none;
            border-radius: 7px;
            cursor: pointer;
            font-size: 17px;
            font-weight: 600;
            width: 100%;
            margin-top: 15px;
            transition: background-color 0.2s ease, box-shadow 0.3s;
        }

        button[type="submit"]:hover {
            background-color: #00e09d;
            box-shadow: 0 4px 10px rgba(0, 201, 141, 0.4);
        }
        /* ------------------------------------- */
        /* END: ADMIN DASHBOARD STYLES APPLIED */
        /* ------------------------------------- */
    </style>
</head>
<body>

<h2><%= edit ? "Edit Feedback" : "Add Feedback" %></h2>

<div class="container">
    <div class="back-button-container">
        <a href="javascript:history.back()" class="back-button"> Back</a>
    </div>

    <form method="post" action="${pageContext.request.contextPath}/feedback">
        <% if(edit){ %>
            <input type="hidden" name="feedback_id" value="<%= f.getFeedback_id() %>">
        <% } %>

        <div class="form-group">
            <label for="bus_id">Bus ID:</label>
            <input type="number" id="bus_id" name="bus_id" value="<%= edit ? f.getBus_id() : "" %>" required>
        </div>

        <div class="form-group">
            <label for="user_type">User Type:</label>
            <select id="user_type" name="user_type" required>
                <option value="student" <%= edit && "student".equals(f.getUser_type()) ? "selected" : "" %>>Student</option>
                <option value="staff" <%= edit && "staff".equals(f.getUser_type()) ? "selected" : "" %>>Staff</option>
                <option value="faculty" <%= edit && "faculty".equals(f.getUser_type()) ? "selected" : "" %>>Faculty</option>
            </select>
        </div>

        <div class="form-group">
            <label for="user_id">User ID:</label>
            <input type="text" id="user_id" name="user_id" value="<%= edit ? f.getUser_id() : "" %>" required>
        </div>

        <div class="form-group">
            <label for="feedback_date">Date:</label>
            <input type="date" id="feedback_date" name="feedback_date" value="<%= edit ? f.getFeedback_date() : "" %>" required>
        </div>

        <div class="form-group">
            <label for="rating">Rating (1-5):</label>
            <input type="number" id="rating" min="1" max="5" name="rating" value="<%= edit ? f.getRating() : "" %>" required>
        </div>

        <div class="form-group">
            <label for="comments">Comments:</label>
            <textarea id="comments" name="comments" rows="4"><%= edit ? f.getComments() : "" %></textarea>
        </div>

        <button type="submit"><%= edit ? "Update Feedback" : "Submit" %></button>

    </form>
</div>

</body>
</html>