<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.mycompany.movieticketbookingsystem.util.DBConnection" %>
<%
if(session == null || session.getAttribute("user") == null){
    response.sendRedirect("index.jsp");
    return;
}
String email = (String) session.getAttribute("user");

try {
    Connection con = DBConnection.getConnection();
    // Get user id
    PreparedStatement ps1 = con.prepareStatement("SELECT id FROM users WHERE email=?");
    ps1.setString(1, email);
    ResultSet rs = ps1.executeQuery();
    if(rs.next()){
        int userId = rs.getInt("id");
        PreparedStatement ps2 = con.prepareStatement("DELETE FROM bookings WHERE user_id=?");
        ps2.setInt(1, userId);
        ps2.executeUpdate();
    }
} catch(Exception e) {}

response.sendRedirect("mybookings.jsp");
%>
