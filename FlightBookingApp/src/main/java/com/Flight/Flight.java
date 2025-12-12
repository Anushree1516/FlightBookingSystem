package com.Flight;

public class Flight {
    private int id;
    private String airline;
    private String fromCity;
    private String toCity;
    private String time;
    private double price;

    public Flight(int id, String airline, String fromCity, String toCity, String time, double price) {
        this.id = id;
        this.airline = airline;
        this.fromCity = fromCity;
        this.toCity = toCity;
        this.time = time;
        this.price = price;
    }

    public String getAirline() { return airline; }
    public String getTime() { return time; }
    public double getPrice() { return price; }
}
