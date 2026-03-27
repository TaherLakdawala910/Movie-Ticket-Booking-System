/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.movieticketbookingsystem.model;

public class Movie {
    private int id;
    private String movieName;
    private String showTime;
    private int price;

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getMovieName() { return movieName; }
    public void setMovieName(String movieName) { this.movieName = movieName; }

    public String getShowTime() { return showTime; }
    public void setShowTime(String showTime) { this.showTime = showTime; }

    public int getPrice() { return price; }
    public void setPrice(int price) { this.price = price; }
}
