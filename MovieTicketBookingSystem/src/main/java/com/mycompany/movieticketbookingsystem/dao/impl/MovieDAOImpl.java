package com.mycompany.movieticketbookingsystem.dao.impl;

import com.mycompany.movieticketbookingsystem.dao.MovieDAO;
import com.mycompany.movieticketbookingsystem.util.DBConnection;
import java.sql.*;

public class MovieDAOImpl implements MovieDAO {

    @Override
    public ResultSet getAllMovies() {
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement("SELECT * FROM movies");
            return ps.executeQuery();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }
}