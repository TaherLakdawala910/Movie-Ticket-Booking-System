<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.mycompany.movieticketbookingsystem.util.DBConnection" %>
<!DOCTYPE html>
<html>
<head>
    <title>Profile - BookMyMovie</title>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="navbar">
        <div class="brand">🎬 BookMyMovie</div>
        <div class="nav-links"><a href="home.jsp">Home</a><a href="movies.jsp">Movies</a><a href="mybookings.jsp">Bookings</a><a href="profile.jsp">Profile</a><a href="about.jsp">About</a></div>
    </div>
    
    <div class="container" style="display: flex; justify-content: center; padding-top: 60px;">
        <%
        if(session == null || session.getAttribute("user") == null){ response.sendRedirect("index.jsp"); return; }
        String email = (String) session.getAttribute("user");
        String userName = (String) session.getAttribute("userName");
        if (userName == null || userName.isEmpty()) { userName = email; }
        %>
        
        <div class="form-box" style="text-align: left; padding: 50px;">
            <h2 style="text-align: center; font-size: 32px; font-weight: 800; margin-bottom: 40px;">My <span class="accent">Profile</span></h2>
            
            <div style="background: rgba(0,0,0,0.4); border: 1px solid var(--glass-border); border-radius: 20px; padding: 30px; margin-bottom: 40px; display: flex; flex-direction: column; gap: 25px;">
                <div>
                    <p style="color: var(--text-secondary); font-size: 12px; font-weight: 800; letter-spacing: 2px; text-transform: uppercase; margin-bottom: 8px;">Pilot Name</p>
                    <p style="font-size: 24px; font-weight: 800; color: #fff;"><%= userName %></p>
                </div>
                <div>
                    <p style="color: var(--text-secondary); font-size: 12px; font-weight: 800; letter-spacing: 2px; text-transform: uppercase; margin-bottom: 8px;">Transmission Address</p>
                    <p style="font-size: 18px; color: var(--accent-1); font-weight: 600;"><%= email %></p>
                </div>
            </div>
            
            <div style="display: flex; flex-direction: column; gap: 15px;">
                <a href="mybookings.jsp" class="btn">View My Tickets</a>
                <a href="clear_bookings.jsp" class="btn btn-secondary" onclick="return confirm('Are you sure you want to nuke your ticket history?');">Clear Past Bookings</a>
                <a href="LogoutServlet" class="btn btn-danger" style="margin-top: 20px;">Disconnect</a>
            </div>
        </div>
    </div>
</body>
</html>
