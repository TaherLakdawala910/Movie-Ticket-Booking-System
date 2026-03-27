<%@ page import="java.sql.*" %>
<%@ page import="com.mycompany.movieticketbookingsystem.util.DBConnection" %>
<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>My Bookings - BookMyMovie</title>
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

<div class="container" style="animation: fadeUp 0.8s ease-out; padding-top: 50px;">
<%
try {
    if(session == null || session.getAttribute("user") == null){
        response.sendRedirect("index.jsp"); return;
    }
    String email = (String) session.getAttribute("user");
    Connection con = DBConnection.getConnection();
    PreparedStatement ps1 = con.prepareStatement("SELECT id FROM users WHERE email=?");
    ps1.setString(1, email);
    ResultSet rs1 = ps1.executeQuery();
    int userId = 0;
    if(rs1.next()){ userId = rs1.getInt("id"); } else { out.println("<div class='form-box'>User not found</div>"); return; }

    PreparedStatement ps2 = con.prepareStatement("SELECT b.id, m.movie_name, b.seats FROM bookings b JOIN movies m ON b.movie_id=m.id WHERE b.user_id=?");
    ps2.setInt(1, userId);
    ResultSet rs2 = ps2.executeQuery();
%>
<div style="max-width: 1000px; margin: 0 auto;">
    <h2 style="font-size: 36px; font-weight: 800; margin-bottom: 30px;">Your <span class="accent">Tickets</span></h2>

    <div class="table-wrapper">
        <table>
            <tr>
                <th>Booking ID</th>
                <th>Movie Title</th>
                <th>Qty</th>
                <th>Amount Spent</th>
            </tr>
            <%
            boolean hasBookings = false;
            while(rs2.next()){
                hasBookings = true;
                int seats = rs2.getInt("seats");
                int totalSpent = seats * 250;
            %>
            <tr>
                <td style="color: var(--text-secondary); font-size: 14px; font-weight: 600;">#<%= rs2.getInt("id") %></td>
                <td style="font-weight: 800; font-size: 18px; color: #fff;"><%= rs2.getString("movie_name") %></td>
                <td><span class="accent" style="font-size: 18px; font-weight: 800;"><%= seats %></span> <span style="color: var(--text-secondary); font-size: 12px;">SEATS</span></td>
                <td style="color: #00f2fe; font-weight: 800; font-size: 18px;">₹<%= totalSpent %></td>
            </tr>
            <% }
            if(!hasBookings) { %>
            <tr><td colspan="4" style="text-align: center; color: var(--text-secondary); padding: 50px; font-size: 16px;">You haven't booked any movies yet. <a href="movies.jsp" style="color: var(--accent-1); text-decoration: none; font-weight: 600;">Book now!</a></td></tr>
            <% } %>
        </table>
    </div>

    <div style="margin-top: 40px;">
        <a href="home.jsp" class="btn btn-secondary">← Back to Dashboard</a>
    </div>
</div>
<% } catch(Exception e){ out.println("<div class='form-box'><h3 style='color: #ff416c;'>ERROR</h3><p>" + e.getMessage() + "</p></div>"); } %>
</div>
</body>
</html>