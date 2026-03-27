/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.mycompany.movieticketbookingsystem.servlet;

import com.mycompany.movieticketbookingsystem.util.DBConnection;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

/**
 *
 * @author Admin
 */
public class BookingServlet extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String movieId = request.getParameter("movieId");
        String seatsStr = request.getParameter("seats");

        if(movieId == null || seatsStr == null || seatsStr.equals("")){
            response.sendRedirect("movies.jsp");
            return;
        }

        int seats = Integer.parseInt(seatsStr);

        try {
            Connection con = DBConnection.getConnection();

            HttpSession session = request.getSession(false);

            if(session == null || session.getAttribute("user") == null){
                response.sendRedirect("index.jsp");
                return;
            }

            String email = (String) session.getAttribute("user");

            PreparedStatement ps1 = con.prepareStatement(
                "SELECT id FROM users WHERE email=?"
            );
            ps1.setString(1, email);
            ResultSet rs = ps1.executeQuery();

            int userId = 0;
            if(rs.next()){
                userId = rs.getInt("id");
            } else {
                response.sendRedirect("index.jsp");
                return;
            }

            PreparedStatement ps2 = con.prepareStatement(
                "INSERT INTO bookings(user_id, movie_id, seats) VALUES(?,?,?)"
            );

            ps2.setInt(1, userId);
            ps2.setInt(2, Integer.parseInt(movieId));
            ps2.setInt(3, seats);

            ps2.executeUpdate();

            response.sendRedirect("success.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("ERROR: " + e.getMessage());
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
