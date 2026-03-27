package com.mycompany.movieticketbookingsystem.dao;

public interface UserDAO {
    boolean registerUser(String name, String email, String password);
    int getUserIdByEmail(String email);
}