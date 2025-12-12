package com.Flight;

import java.io.IOException;
import java.sql.*;
import java.util.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/FlightSearchServlet")
public class FlightSearchServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String fromCity = request.getParameter("fromCity").trim().toLowerCase();
        String toCity = request.getParameter("toCity").trim().toLowerCase();
        String date = request.getParameter("date").trim();

        List<Flight> flights = new ArrayList<>();

        try (Connection con = DBConnection.getConnection()) {

            String query = "SELECT * FROM flights WHERE LOWER(from_city)=? AND LOWER(to_city)=? AND flight_date=?";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, fromCity);
            ps.setString(2, toCity);
            ps.setDate(3, java.sql.Date.valueOf(date));

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Flight flight = new Flight(
                        rs.getInt("id"),
                        rs.getString("airline"),
                        rs.getString("from_city"),
                        rs.getString("to_city"),
                        rs.getString("departure_time"),
                        rs.getDouble("price")
                );
                flights.add(flight);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        System.out.println("Query executed for: " + fromCity + " → " + toCity + " on " + date);
        System.out.println("Flights found: " + flights.size());

        request.setAttribute("flights", flights);
        request.setAttribute("fromCity", fromCity);
        request.setAttribute("toCity", toCity);
        request.setAttribute("date", date);

        RequestDispatcher rd = request.getRequestDispatcher("results.jsp");
        rd.forward(request, response);
    }
}
