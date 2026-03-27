<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>About - BookMyMovie</title>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="navbar">
        <div class="brand">🎬 BookMyMovie</div>
        <div class="nav-links">
            <% if(session != null && session.getAttribute("user") != null) { %>
                <a href="home.jsp">Home</a>
                <a href="movies.jsp">Movies</a>
                <a href="mybookings.jsp">Bookings</a>
                <a href="profile.jsp">Profile</a>
                <a href="about.jsp">About</a>
            <% } else { %>
                <a href="index.jsp">Login</a>
                <a href="register.jsp">Register</a>
                <a href="about.jsp">About</a>
            <% } %>
        </div>
    </div>
    
    <div class="container" style="display: flex; justify-content: center; padding-top: 80px; animation: fadeUp 0.8s ease-out;">
        <div class="form-box" style="max-width: 800px; padding: 60px; text-align: center;">
            <h2 style="font-size: 42px; font-weight: 800; margin-bottom: 30px;">The Next Generation of <span class="accent">Cinema</span></h2>
            
            <p style="color: var(--text-secondary); font-size: 18px; line-height: 1.8; margin-bottom: 25px;">
                Welcome to <strong>BookMyMovie</strong>, the most advanced, visually stunning booking platform engineered for cinephiles. We believe that your IMAX experience begins the moment you open our app.
            </p>
            
            <p style="color: var(--text-secondary); font-size: 18px; line-height: 1.8; margin-bottom: 45px;">
                Designed with a premium glassmorphic interface, dynamic seat rendering, and seamless checkout pipelines, BookMyMovie ensures your transition from your living room to the theater is flawlessly cinematic.
            </p>
            
            <div style="display: flex; gap: 20px; justify-content: center;">
                <a href="movies.jsp" class="btn" style="padding: 15px 40px; font-size: 16px;">Browse Films</a>
                <a href="home.jsp" class="btn btn-secondary" style="padding: 15px 40px; font-size: 16px;">Return to Hub</a>
            </div>
        </div>
    </div>
</body>
</html>
