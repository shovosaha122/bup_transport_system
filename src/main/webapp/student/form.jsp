<%@ page import="models.Student" %>

<%
    Student s = (Student) request.getAttribute("student");
    boolean edit = (s != null);
%>

<!DOCTYPE html>
<html>
<head>
    <title>Student Form</title>
    <style>
        /* [STYLES ARE UNCHANGED, OMITTED FOR BREVITY] */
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
        
        * {
            position: relative;
            z-index: 1;
        }

        h2 {
            color: #eaffe3; 
            margin-bottom: 20px;
            border-bottom: 3px solid #00c98d; 
            padding-bottom: 10px;
            width: 100%;
            max-width: 450px; 
            text-align: center;
            text-shadow: 0 0 8px rgba(0, 255, 153, 0.5);
        }

        form {
            background: rgba(255, 255, 255, 0.15); 
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.25);
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.4);
            width: 100%;
            max-width: 450px; 
            color: #fff; 
        }

        form br {
            content: "";
            display: block;
            margin: 5px 0;
        }

        input[type="text"],
        input[type="number"],
        input[type="date"],
        input[type="email"], 
        select {
            width: 100%;
            padding: 10px;
            margin-top: 5px;
            margin-bottom: 15px;
            display: inline-block;
            border: 1px solid #ccc;
            border-radius: 4px;
            box-sizing: border-box;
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

        button[type="submit"] {
            background-color: #00c98d; 
            color: #003d2e; 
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

<h2><%= edit ? "Edit Student" : "Add New Student" %></h2>

<div class="back-button-container">
    <a href="javascript:history.back()" class="back-button"> Back</a>
</div>

<form method="post" action="${pageContext.request.contextPath}/student">

<% 
    // FIX: Only include student_id in the form if we are in edit mode
    if(edit && s.getStudent_id() != null && !s.getStudent_id().isEmpty()){ 
%>
    <input type="hidden" name="student_id" value="<%= s.getStudent_id() %>">
<% } %>

Name:
<input type="text" name="name" value="<%= edit ? s.getName() : "" %>" required><br><br>

Department ID:
<input type="text" name="department_id" value="<%= edit ? s.getDepartment_id() : "" %>" required><br><br>
Password:
<input type="text" name="student_pass" value="<%= edit ? s.getStudent_pass() : "" %>" required><br><br> 
Email:
<input type="email" name="email" value="<%= edit ? s.getEmail() : "" %>"><br><br>

Phone:
<input type="text" name="phone" value="<%= edit ? s.getPhone() : "" %>"><br><br>

Admission Year:
<input type="number" name="admission_year" min="2010" max="2050" value="<%= edit ? s.getAdmission_year() : "" %>"><br><br>


    <button type="submit"><%= edit ? "Update Student" : "Submit" %></button>
</form>

</body>
</html>