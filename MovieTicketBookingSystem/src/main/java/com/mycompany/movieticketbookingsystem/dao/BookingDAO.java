package com.mycompany.movieticketbookingsystem.dao;

import java.sql.ResultSet;

public interface BookingDAO {
    boolean bookTicket(int userId, int movieId, int seats);
    ResultSet getBookingsByUser(int userId);
}