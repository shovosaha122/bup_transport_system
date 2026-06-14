<%@page contentType="text/html;charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Welcome to BUP Transport System</title>

<style>

    /* ------------------------------------- */
    /*          FULLSCREEN BACKGROUND        */
    /* ------------------------------------- */

    body {
        margin: 0;
        padding: 0;
        font-family: 'Segoe UI', Tahoma, sans-serif;

        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;

        background: url('bup_campus4.png') no-repeat center center fixed;
        background-size: cover;
        position: relative;
    }

    /* Dark + Greenish Gradient Overlay */
    body::before {
        content: "";
        position: absolute;
        top: 0; left: 0;
        width: 100%; height: 100%;
        background: linear-gradient(
            rgba(0, 0, 0, 0.55), 
            rgba(0, 106, 78, 0.55)
        );
        backdrop-filter: blur(2px);
        z-index: 0;
    }

    /* ------------------------------------- */
    /*          WELCOME CARD (Glass UI)      */
    /* ------------------------------------- */

    .welcome-content {
        z-index: 2;
        background: rgba(255, 255, 255, 0.15);
        padding: 50px 70px;
        border-radius: 18px;
        backdrop-filter: blur(18px);
        -webkit-backdrop-filter: blur(18px);
        border: 1px solid rgba(255,255,255,0.25);
        text-align: center;

        box-shadow: 0 15px 35px rgba(0,0,0,0.4);

        animation: floatCard 3.5s ease-in-out infinite;
    }

    /* FLOAT ANIMATION */
    @keyframes floatCard {
        0% { transform: translateY(0px); }
        50% { transform: translateY(-12px); }
        100% { transform: translateY(0px); }
    }

    /* ------------------------------------- */
    /*               LOGO GLOW               */
    /* ------------------------------------- */

    .logo {
        width: 130px;
        margin-bottom: 25px;
        filter: drop-shadow(0 0 12px rgba(255,255,255,0.8));
        animation: glow 2.5s ease-in-out infinite;
    }

    @keyframes glow {
        0% { filter: drop-shadow(0 0 8px rgba(255,255,255,0.6)); }
        50% { filter: drop-shadow(0 0 18px rgba(255,255,255,1)); }
        100% { filter: drop-shadow(0 0 8px rgba(255,255,255,0.6)); }
    }

    /* ------------------------------------- */
    /*               TEXT STYLE              */
    /* ------------------------------------- */

    h1 {
        color: #ffffff;
        font-size: 3.2em;
        letter-spacing: 1px;
        margin: 0;
        font-weight: 700;
        text-shadow: 0 0 10px rgba(0,0,0,0.4);
    }

    p {
        color: #e3ffe9;
        font-size: 1.6em;
        margin-bottom: 35px;
        text-shadow: 0 0 8px rgba(0,0,0,0.4);
    }

    /* ------------------------------------- */
    /*     BRIGHT NEON GREEN LOGIN BUTTON    */
    /* ------------------------------------- */
    .login-button {
        display: inline-block;
        background: linear-gradient(90deg, #00ff99, #00d68f);
        color: white;
        text-decoration: none;
        padding: 15px 45px;
        border-radius: 10px;

        font-size: 1.4em;
        font-weight: bold;
        letter-spacing: 1px;

        box-shadow:
            0 0 12px rgba(0,255,153,0.8),
            0 0 25px rgba(0,255,153,0.6);

        transition: 0.3s ease;
    }

    .login-button:hover {
        background: linear-gradient(90deg, #00ffc3, #00ff9d);
        transform: scale(1.05);
        box-shadow:
            0 0 18px rgba(0,255,170,1),
            0 0 35px rgba(0,255,170,0.9);
    }

</style>

</head>

<body>

<div class="welcome-content">
    <img src="bup_logo.png" class="logo" alt="BUP Logo">

    <h1>Welcome To</h1>
    <p>BUP Transport System</p>

    <a href="login.jsp" class="login-button">Go to Login Page</a>
</div>

</body>
</html>
