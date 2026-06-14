<%@page contentType="text/html;charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>BUP Transport System - Login</title>

    <style>

        /* ---- FULLSCREEN BACKGROUND IMAGE ---- */
        body {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Arial, sans-serif;

            background: url('bup_campus4.png') no-repeat center center fixed;
            background-size: cover;

            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;

            position: relative;
        }

        /* Dark overlay */
        body::before {
            content: "";
            position: absolute;
            top: 0; left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 40, 0, 0.45);
            backdrop-filter: blur(2px);
        }

        .login-container {
            z-index: 2;
            width: 360px;
            padding: 0 20px;
        }

        /* ---- GLASS LOGIN CARD ---- */
        .login-card {
            background: rgba(255, 255, 255, 0.15);
            padding: 35px 30px;
            border-radius: 15px;
            backdrop-filter: blur(15px);
            -webkit-backdrop-filter: blur(15px);
            border: 1px solid rgba(255,255,255,0.3);
            box-shadow: 0 10px 25px rgba(0,0,0,0.3);
            text-align: center;
            animation: fadeIn 1.2s ease;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0px); }
        }

        .logo {
            width: 90px;
            margin-bottom: 10px;
        }

        h2 {
            color: white;
            margin-bottom: 25px;
            letter-spacing: 1px;
            font-weight: 600;
        }

        /* ---- INPUT FIELDS ---- */
        label {
            color: white;
            font-weight: 500;
            display: block;
            text-align: left;
            margin: 10px 0 4px 3px;
        }

        input {
            width: 100%;
            padding: 12px;
            background: rgba(255,255,255,0.25);
            border: 1px solid rgba(255,255,255,0.4);
            border-radius: 8px;
            color: white;
            font-size: 15px;
            outline: none;
            transition: 0.3s;
        }

        input::placeholder { color: #e8e8e8; }

        input:focus {
            background: rgba(255,255,255,0.35);
            border-color: white;
        }

        /* ---- FIXED SELECT DROPDOWN ---- */
        select {
            width: 100%;
            padding: 12px;
            background: rgba(0,0,0,0.45); /* darker background */
            border: 1px solid rgba(255,255,255,0.4);
            border-radius: 8px;
            color: white;  /* visible text */
            font-size: 15px;
            outline: none;
            transition: 0.3s;
            appearance: none;
        }

        select option {
            background: #004d33; /* dark green dropdown */
            color: white;
            font-weight: 500;
        }

        select:focus {
            background: rgba(0,0,0,0.6);
            border-color: #ffffff;
        }

        /* ---- LOGIN BUTTON ---- */
        button {
            width: 100%;
            margin-top: 18px;
            padding: 12px;
            background: #1b5e20;
            border: none;
            border-radius: 8px;
            color: white;
            font-size: 17px;
            font-weight: 600;
            cursor: pointer;
            transition: 0.3s;
        }

        button:hover {
            background: #2e7d32;
            transform: translateY(-2px);
        }

        /* ---- ERROR ---- */
        .error {
            color: #ffcccc;
            margin-top: 12px;
            font-weight: bold;
        }

        /* ---- BACK BUTTON ---- */
        .back-button {
            margin-top: 20px;
            display: inline-block;
            padding: 8px 15px;
            background: rgba(255,255,255,0.25);
            color: white;
            border-radius: 8px;
            font-weight: bold;
            text-decoration: none;
            backdrop-filter: blur(5px);
            transition: 0.3s;
        }

        .back-button:hover {
            background: rgba(255,255,255,0.4);
        }

    </style>
</head>

<body>

<div class="login-container">
    <div class="login-card">

        <img src="bup_logo.png" class="logo" alt="BUP Logo">

        <h2>BUP Transport System</h2>

        <form method="post" action="login">

            <label>ID</label>
            <input type="text" name="id" required/>

            <label>Password</label>
            <input type="password" name="password" required/>

            <label>Role</label>
            <select name="role">
                <option value="admin">Admin</option>
                <option value="faculty">Faculty</option>
                <option value="staff">Staff</option>
                <option value="student">Student</option>
            </select>

            <button type="submit">Login</button>
        </form>

        <div class="error">
            <%= request.getAttribute("error") == null ? "" : request.getAttribute("error") %>
        </div>

        <a href="${pageContext.request.contextPath}/index.jsp" class="back-button">Back</a>

    </div>
</div>

</body>
</html>
