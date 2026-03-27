<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Login - BookMyMovie</title>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        body {
            background: radial-gradient(circle at center, rgba(15, 12, 41, 0.7), rgba(0, 0, 0, 0.95)), 
                        url('https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?q=80&w=2070&auto=format&fit=crop') no-repeat center center/cover;
            background-blend-mode: overlay;
        }
        .navbar { background: transparent; border: none; backdrop-filter: none; position: absolute; width: 100%; top: 0; }
    </style>
</head>
<body>
    <div class="navbar">
        <div class="brand">🎬 BookMyMovie</div>
        <div class="nav-links"><a href="about.jsp">About</a></div>
    </div>
    <div class="container" style="height: 100vh; display: flex; justify-content: center; align-items: center; padding: 0;">
        <div class="form-box">
            <h2 style="font-size: 36px; margin-bottom: 5px; font-weight: 800;">Welcome to <span class="accent">Movies</span></h2>
            <p style="color: var(--text-secondary); margin-bottom: 35px; font-size: 16px;">Sign in to secure your exclusive seats.</p>
            <form action="LoginServlet" method="post">
                <input type="email" name="email" placeholder="Email Address" required>
                <input type="password" name="password" placeholder="Password" required>
                <button type="submit" class="btn" style="width: 100%;">Login To Your Account</button>
            </form>
            <div style="margin-top: 25px; text-align: center;">
                <p style="color: var(--text-secondary);">New to BookMyMovie? <a href="register.jsp" style="color: var(--accent-1); text-decoration: none; font-weight: 600;">Create an account</a></p>
            </div>
        </div>
    </div>
</body>
</html>
