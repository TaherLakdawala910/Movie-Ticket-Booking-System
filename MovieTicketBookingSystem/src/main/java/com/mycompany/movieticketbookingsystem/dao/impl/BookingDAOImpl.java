package com.mycompany.movieticketbookingsystem.dao.impl;

import com.mycompany.movieticketbookingsystem.dao.BookingDAO;
import com.mycompany.movieticketbookingsystem.util.DBConnection;
import java.sql.*;

public class BookingDAOImpl implements BookingDAO {

    @Override
    public boolean bookTicket(int userId, int movieId, int seats) {
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO bookings(user_id,movie_id,seats) VALUES(?,?,?)"
            );

            ps.setInt(1, userId);
            ps.setInt(2, movieId);
            ps.setInt(3, seats);

            ps.executeUpdate();
            return true;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    @Override
    public ResultSet getBookingsByUser(int userId) {
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "SELECT b.id, m.movie_name, b.seats FROM bookings b JOIN movies m ON b.movie_id=m.id WHERE b.user_id=?"
            );

            ps.setInt(1, userId);
            return ps.executeQuery();

        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }
}