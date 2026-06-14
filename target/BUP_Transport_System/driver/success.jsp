<!DOCTYPE html>
<html>
<head>
    <title>Success</title>
    <style>
        body { font-family: Arial, sans-serif; text-align: center; padding-top: 50px; background-color: #e9ecef; }
        .success-box { background-color: #fff; padding: 40px; border-radius: 8px; box-shadow: 0 4px 10px rgba(0,0,0,0.1); display: inline-block; }
        h1 { color: #28a744; } /* Green color for success */
        a { color: #007bff; text-decoration: none; margin: 0 10px; }
    </style>
</head>
<body>
    <div class="success-box">
        <h1>? Operation Successful!</h1>
        <p>The bus record has been successfully saved or updated.</p>
        <br>
        <a href="<%= request.getContextPath() %>/driver">View Driver List</a>
        <a href="<%= request.getContextPath() %>/driver?action=new">Add Another Driver</a>
    </div>
</body>
</html>
