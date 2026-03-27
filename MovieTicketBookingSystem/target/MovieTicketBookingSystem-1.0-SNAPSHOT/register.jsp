<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Register - BookMyMovie</title>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        body {
            background: radial-gradient(circle at center, rgba(30, 15, 40, 0.7), rgba(0, 0, 0, 0.95)), 
                        url('https://images.unsplash.com/photo-1536440136628-849c177e76a1?q=80&w=2000&auto=format&fit=crop') no-repeat center center/cover;
            background-blend-mode: overlay;
        }
        .navbar { background: transparent; border: none; backdrop-filter: none; position: absolute; width: 100%; top: 0; }
    </style>
</head>
<body>
    <div class="navbar">
        <div class="brand">🎬 BookMyMovie</div>
        <div class="nav-links"><a href="index.jsp">Login</a> <a href="about.jsp">About</a></div>
    </div>
    <div class="container" style="height: 100vh; display: flex; justify-content: center; align-items: center; padding: 0;">
        <div class="form-box">
            <h2 style="font-size: 36px; margin-bottom: 5px; font-weight: 800;">Join the <span class="accent">Club</span></h2>
            <p style="color: var(--text-secondary); margin-bottom: 35px; font-size: 16px;">Create your cinematic profile.</p>
            <form action="RegisterServlet" method="post">
                <input type="text" name="name" placeholder="Full Name" required>
                <input type="email" name="email" placeholder="Email Address" required>
                <input type="password" name="password" placeholder="Password" required>
                <button type="submit" class="btn" style="width: 100%;">Create Account</button>
            </form>
            <div style="margin-top: 25px; text-align: center;">
                <p style="color: var(--text-secondary);">Already a member? <a href="index.jsp" style="color: var(--accent-1); text-decoration: none; font-weight: 600;">Sign in directly</a></p>
            </div>
        </div>
    </div>
</body>
</html>
