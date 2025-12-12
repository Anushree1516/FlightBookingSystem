<%@ page import="java.sql.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Booking Confirmation | Smart Flight Finder</title>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">
<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: 'Poppins', sans-serif;
    }

    body {
        background: linear-gradient(135deg, #cfd9df, #e2ebf0);
        display: flex;
        justify-content: center;
        align-items: center;
        min-height: 100vh;
        flex-direction: column;
    }

    .ticket {
        background: #fff;
        border-radius: 20px;
        box-shadow: 0 15px 35px rgba(0,0,0,0.2);
        width: 500px;
        overflow: hidden;
        animation: fadeIn 1s ease-in-out;
    }

    .ticket-header {
        background: linear-gradient(135deg, #0072ff, #00c6ff);
        color: white;
        text-align: center;
        padding: 25px 20px;
    }

    .ticket-header h2 {
        font-size: 1.8rem;
        font-weight: 700;
    }

    .ticket-header p {
        font-size: 0.9rem;
        margin-top: 5px;
    }

    .ticket-body {
        padding: 30px;
    }

    .details {
        display: flex;
        justify-content: space-between;
        margin-bottom: 10px;
    }

    .details b {
        color: #0072ff;
    }

    hr {
        border: 0;
        border-top: 1px dashed #ccc;
        margin: 20px 0;
    }

    .passenger-info, .flight-info {
        margin-bottom: 20px;
    }

    .thankyou {
        text-align: center;
        padding: 15px;
        background: linear-gradient(135deg, #00c6ff, #0072ff);
        color: white;
        font-weight: 600;
        font-size: 1.1rem;
        border-bottom-left-radius: 20px;
        border-bottom-right-radius: 20px;
        animation: glow 2s infinite alternate;
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(30px); }
        to { opacity: 1; transform: translateY(0); }
    }

    @keyframes glow {
        from { box-shadow: 0 0 10px #00c6ff; }
        to { box-shadow: 0 0 25px #0072ff; }
    }

    .plane-icon {
        font-size: 3rem;
        text-align: center;
        color: #0072ff;
        animation: fly 2s ease-in-out infinite alternate;
    }

    @keyframes fly {
        from { transform: translateY(0); }
        to { transform: translateY(-10px); }
    }

    .btn-container {
        text-align: center;
        margin-top: 25px;
    }

    .home-btn {
        text-decoration: none;
        background: linear-gradient(135deg, #0072ff, #00c6ff);
        color: white;
        padding: 12px 25px;
        border-radius: 10px;
        font-weight: 600;
        transition: 0.3s;
        display: inline-block;
    }

    .home-btn:hover {
        transform: scale(1.05);
        background: linear-gradient(135deg, #005ed6, #009edb);
    }
</style>
</head>
<body>
<%
    String name = request.getParameter("name");
    String email = request.getParameter("email");
    String phone = request.getParameter("phone");
    String gender = request.getParameter("gender");
    String airline = request.getParameter("airline");
    String fromCity = request.getParameter("fromCity");
    String toCity = request.getParameter("toCity");
    String departureTime = request.getParameter("departureTime");
    String price = request.getParameter("price");

    // Optional database save
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/flightdb", "root", "yourpassword");
        PreparedStatement ps = con.prepareStatement(
            "INSERT INTO bookings (name, email, phone, gender, airline, from_city, to_city, price, booking_date) VALUES (?, ?, ?, ?, ?, ?, ?, ?, NOW())"
        );
        ps.setString(1, name);
        ps.setString(2, email);
        ps.setString(3, phone);
        ps.setString(4, gender);
        ps.setString(5, airline);
        ps.setString(6, fromCity);
        ps.setString(7, toCity);
        ps.setDouble(8, Double.parseDouble(price));
        ps.executeUpdate();
        con.close();
    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<div class="ticket">
    <div class="ticket-header">
        <h2>✅ Booking Confirmed!</h2>
        <p>Smart Flight Finder | Flight Ticket</p>
    </div>

    <div class="ticket-body">
        <div class="plane-icon">✈️</div>
        <div class="flight-info">
            <div class="details"><b>Airline:</b> <span><%= airline %></span></div>
            <div class="details"><b>From:</b> <span><%= fromCity %></span></div>
            <div class="details"><b>To:</b> <span><%= toCity %></span></div>
            <div class="details"><b>Departure Time:</b> <span><%= departureTime %></span></div>
            <div class="details"><b>Price:</b> ₹<%= price %></div>
        </div>

        <hr>

        <div class="passenger-info">
            <div class="details"><b>Passenger Name:</b> <span><%= name %></span></div>
            <div class="details"><b>Gender:</b> <span><%= gender %></span></div>
            <div class="details"><b>Email:</b> <span><%= email %></span></div>
            <div class="details"><b>Phone:</b> <span><%= phone %></span></div>
        </div>

        <hr>
        <p style="text-align:center; color:#0072ff;">Booking Date: 
            <%= new java.text.SimpleDateFormat("yyyy-MM-dd HH:mm:ss").format(new java.util.Date()) %>
        </p>
    </div>

    <div class="thankyou">
        🎉 Thank you for booking with Smart Flight Finder!  
        <br>Have a safe and pleasant journey ✈️💙
    </div>
</div>

<div class="btn-container">
    <a href="index.jsp" class="home-btn">🏠 Go to Home Page</a>
</div>

</body>
</html>
