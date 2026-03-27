<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Dashboard - BookMyMovie</title>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="navbar">
        <div class="brand">🎬 BookMyMovie</div>
        <div class="nav-links">
            <a href="home.jsp">Home</a>
            <a href="movies.jsp">Movies</a>
            <a href="mybookings.jsp">Bookings</a>
            <a href="profile.jsp">Profile</a>
            <a href="about.jsp">About</a>
        </div>
    </div>

<%
if(session == null || session.getAttribute("user") == null){
    response.sendRedirect("index.jsp");
    return;
}
String userName = (String) session.getAttribute("userName");
if (userName == null || userName.isEmpty()) { userName = (String) session.getAttribute("user"); }
%>

<div class="container" style="padding-top: 60px;">
    <!-- Hero Banner -->
    <div style="background: linear-gradient(to right, rgba(0,0,0,0.95) 20%, transparent), url('https://images.unsplash.com/photo-1534447677768-be436bb09401?q=80&w=2000&auto=format&fit=crop') no-repeat center right/cover; padding: 100px 60px; border-radius: 30px; box-shadow: 0 30px 60px rgba(0,0,0,0.8); border: 1px solid var(--glass-border); margin-bottom: 60px; position: relative; overflow: hidden; animation: fadeUp 0.8s ease-out;">
        <h1 style="font-size: 64px; margin-bottom: 20px; font-weight: 800; max-width: 600px; line-height: 1.1;">Welcome back, <br><span class="accent"><%= userName %></span>!</h1>
        <p style="color: #ccc; font-size: 18px; max-width: 500px; margin-bottom: 40px; line-height: 1.6;">Your premium portal to the most anticipated blockbusters. Secure your VIP seats now before they sell out.</p>
        <div style="display: flex; gap: 20px;">
            <a href="movies.jsp" class="btn" style="font-size: 16px; padding: 15px 35px;">🎬 Browse Now</a>
            <a href="mybookings.jsp" class="btn btn-secondary" style="font-size: 16px; padding: 15px 35px;">🎟 My Tickets</a>
        </div>
    </div>

    <!-- Extra Movie Info Section -->
    <h3 style="font-size: 32px; font-weight: 800; margin-bottom: 30px; display: flex; align-items: center; gap: 15px;">IMDb Top Picks <span style="font-size: 24px;">🔥</span></h3>
    <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(350px, 1fr)); gap: 30px;">
        <div class="movie-card" style="padding: 30px; min-height: 200px; display: flex; flex-direction: column; justify-content: center; background: radial-gradient(circle at top right, rgba(0, 242, 254, 0.1), transparent), var(--glass-bg); cursor: default;">
            <div style="display: flex; justify-content: space-between; align-items: flex-start; margin-bottom: 20px;">
                <h4 style="margin: 0; font-size: 26px; font-weight: 800; color: #fff;">Dune: Part Two</h4>
                <div style="background: #f5c518; color: black; padding: 6px 12px; border-radius: 8px; font-weight: 800; font-size: 14px; box-shadow: 0 5px 15px rgba(245, 197, 24, 0.3);">IMDb 8.8</div>
            </div>
            <p style="color: var(--text-secondary); font-size: 16px; line-height: 1.6; margin-bottom: 25px;">Sci-Fi masterpiece. An absolute visual spectacle that demands to be seen on the biggest screen possible.</p>
            <a href="movies.jsp" style="color: var(--accent-1); text-decoration: none; font-weight: 600; font-size: 16px; display: flex; align-items: center; gap: 5px;">Book Tickets <span>→</span></a>
        </div>

        <div class="movie-card" style="padding: 30px; min-height: 200px; display: flex; flex-direction: column; justify-content: center; background: radial-gradient(circle at top right, rgba(0, 242, 254, 0.1), transparent), var(--glass-bg); cursor: default;">
            <div style="display: flex; justify-content: space-between; align-items: flex-start; margin-bottom: 20px;">
                <h4 style="margin: 0; font-size: 26px; font-weight: 800; color: #fff;">Oppenheimer</h4>
                <div style="background: #f5c518; color: black; padding: 6px 12px; border-radius: 8px; font-weight: 800; font-size: 14px; box-shadow: 0 5px 15px rgba(245, 197, 24, 0.3);">IMDb 8.4</div>
            </div>
            <p style="color: var(--text-secondary); font-size: 16px; line-height: 1.6; margin-bottom: 25px;">Christopher Nolan's towering achievement. A thrilling biographical drama about the father of the atomic bomb.</p>
            <a href="movies.jsp" style="color: var(--accent-1); text-decoration: none; font-weight: 600; font-size: 16px; display: flex; align-items: center; gap: 5px;">Book Tickets <span>→</span></a>
        </div>
    </div>
</div>
</body>
</html>
