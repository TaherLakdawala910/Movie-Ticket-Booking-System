<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Success - BookMyMovie</title>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="navbar">
        <div class="brand">🎬 BookMyMovie</div>
        <div class="nav-links"><a href="home.jsp">Home</a><a href="movies.jsp">Movies</a><a href="mybookings.jsp">Bookings</a><a href="profile.jsp">Profile</a><a href="about.jsp">About</a></div>
    </div>

    <div class="container" style="display: flex; justify-content: center; align-items: center; height: 80vh;">
        <div class="form-box" style="text-align: center; padding: 60px 40px;">
            <div style="width: 100px; height: 100px; background: linear-gradient(45deg, var(--accent-1), var(--accent-2)); border-radius: 50%; display: flex; justify-content: center; align-items: center; margin: 0 auto 30px; box-shadow: 0 10px 30px rgba(0, 242, 254, 0.4); animation: popIn 0.6s cubic-bezier(0.175, 0.885, 0.32, 1.275);">
                <span style="color: #fff; font-size: 50px;">✓</span>
            </div>
            <h2 style="font-size: 32px; font-weight: 800; margin-bottom: 15px;">Booking <span class="accent">Confirmed!</span></h2>
            <p style="color: var(--text-secondary); font-size: 16px; margin-bottom: 40px; line-height: 1.6;">Your seats have been successfully reserved. Get your popcorn ready for an unforgettable experience.</p>
            
            <div style="display: flex; gap: 15px; justify-content: center;">
                <a href="mybookings.jsp" class="btn">View Tickets</a>
                <a href="home.jsp" class="btn btn-secondary">Dashboard</a>
            </div>
        </div>
    </div>
</body>
</html>
