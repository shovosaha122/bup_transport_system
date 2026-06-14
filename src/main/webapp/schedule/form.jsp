<%@ page import="models.Schedule" %>

<%
    Schedule s = (Schedule) request.getAttribute("schedule");
    boolean edit = (s != null);
%>

<!DOCTYPE html>
<html>
<head>
    <title>Schedule Form</title>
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
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.4);
            width: 100%;
            max-width: 450px; /* Match H2 width */
            color: #fff; /* Form text white */
        }

        form br {
            content: "";
            display: block;
            margin: 5px 0;
        }

        /* Style for labels and inputs */
        input[type="text"],
        input[type="number"],
        input[type="date"],
        input[type="time"], /* Added time type */
        select {
            width: 100%;
            padding: 10px;
            margin-top: 5px;
            margin-bottom: 15px;
            display: inline-block;
            border: 1px solid #ccc;
            border-radius: 4px;
            box-sizing: border-box;
            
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

        select {
            height: 40px;
        }

        /* Style for the submit button */
        button[type="submit"] {
            background-color: #00c98d; /* Bright green color */
            color: #003d2e; /* Dark text */
            padding: 12px 20px;
            border: none;
            border-radius: 7px;
            cursor: pointer;
            font-size: 16px;
            font-weight: bold;
            width: 100%;
            transition: background-color 0.3s ease, box-shadow 0.3s;
        }

        button[type="submit"]:hover {
            background-color: #00e09d;
            box-shadow: 0 4px 10px rgba(0, 201, 141, 0.4);
        }
        
        /* Style for the Back Button */
        .back-button {
            display: inline-block;
            background-color: #6c757d;  
            color: white;
            padding: 8px 15px;
            border-radius: 7px;
            text-decoration: none;
            font-weight: bold;
            transition: background-color 0.3s ease;
        }

        .back-button:hover {
            background-color: #5a6268;
        }
        
        /* Container to position the back button (updated to match form width) */
        .back-button-container {
            width: 100%;
            max-width: 450px; 
            display: flex;
            justify-content: flex-start;
            margin-bottom: 15px;
        }
        /* ------------------------------------- */
        /* END: ADMIN DASHBOARD STYLES APPLIED */
        /* ------------------------------------- */
    </style>
</head>
<body>

<h2><%= edit ? "Edit Schedule" : "Add New Schedule" %></h2>

<div class="back-button-container">
    <a href="javascript:history.back()" class="back-button"> Back</a>
</div>

<form method="post" action="${pageContext.request.contextPath}/schedule">

<% if(edit){ %>
    <input type="hidden" name="schedule_id" value="<%= s.getSchedule_id() %>">
<% } %>

Bus ID: <input type="number" name="bus_id" value="<%= edit ? s.getBus_id() : "" %>" required><br><br>

Route ID: <input type="number" name="route_id" value="<%= edit ? s.getRoute_id() : "" %>" required><br><br>

Departure Time: <input type="time" name="departure_time" value="<%= edit ? s.getDeparture_time() : "" %>"><br><br>

Arrival Time: <input type="time" name="arrival_time" value="<%= edit ? s.getArrival_time() : "" %>"><br><br>

Days of Week: <input type="text" name="days_of_week" value="<%= edit ? s.getDays_of_week() : "Sat, Sun, Mon" %>"><br><br>

 <button type="submit"><%= edit ? "Update Schedule" : "Submit" %></button>

</form>

</body>
</html>