<%@ page import="java.util.*, com.Flight.Flight" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Available Flights | Smart Flight Finder</title>

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">

<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: 'Poppins', sans-serif;
    }

    body {
        background: linear-gradient(to right, #e3f2fd, #bbdefb);
        min-height: 100vh;
    }

    /* ===== NAVBAR ===== */
    nav {
        position: fixed;
        width: 100%;
        top: 0;
        left: 0;
        z-index: 1000;
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 20px 80px;
        background: rgba(0, 0, 0, 0.7);
        backdrop-filter: blur(8px);
    }

    .logo {
        color: #00c3ff;
        font-size: 1.8rem;
        font-weight: 700;
    }

    nav ul {
        list-style: none;
        display: flex;
        gap: 30px;
    }

    nav ul li a {
        color: #fff;
        text-decoration: none;
        font-weight: 500;
        transition: 0.3s;
    }

    nav ul li a:hover {
        color: #00c3ff;
    }

    /* ===== HEADER ===== */
    .header {
        text-align: center;
        padding-top: 130px;
        color: #0d47a1;
    }

    .header h1 {
        font-size: 2.5rem;
        font-weight: 700;
        margin-bottom: 10px;
    }

    .header p {
        font-size: 1.1rem;
        color: #333;
        margin-bottom: 40px;
    }

    /* ===== FLIGHT TABLE ===== */
    .table-container {
        width: 90%;
        max-width: 1000px;
        margin: auto;
        background: white;
        border-radius: 15px;
        box-shadow: 0 8px 30px rgba(0,0,0,0.2);
        overflow: hidden;
        animation: fadeInUp 1.2s ease;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        text-align: center;
    }

    thead {
        background: linear-gradient(135deg, #0072ff, #00c3ff);
        color: white;
    }

    th, td {
        padding: 15px 20px;
        font-size: 1rem;
        border-bottom: 1px solid #ddd;
    }

    tr:hover {
        background-color: #f1f9ff;
        transition: 0.3s;
    }

    .no-flights {
        text-align: center;
        padding: 50px;
        font-size: 1.2rem;
        color: #555;
    }

    /* ===== BUTTON ===== */
    .btn {
        background: linear-gradient(135deg, #00c3ff, #0072ff);
        color: white;
        border: none;
        border-radius: 8px;
        padding: 10px 18px;
        font-weight: 600;
        cursor: pointer;
        transition: 0.3s;
    }

    .btn:hover {
        transform: scale(1.05);
        background: linear-gradient(135deg, #009edb, #005ed6);
    }

    .home-btn {
        display: block;
        margin: 40px auto;
        width: fit-content;
        text-decoration: none;
    }

    /* ===== FOOTER ===== */
    footer {
        margin-top: 60px;
        background: #0b0b0b;
        color: #aaa;
        text-align: center;
        padding: 30px 0;
    }

    footer h3 {
        color: #00c3ff;
        margin-bottom: 8px;
    }

    /* ===== ANIMATION ===== */
    @keyframes fadeInUp {
        from { opacity: 0; transform: translateY(50px); }
        to { opacity: 1; transform: translateY(0); }
    }

    @media (max-width: 768px) {
        nav {
            flex-direction: column;
            padding: 15px;
        }
        .header h1 {
            font-size: 2rem;
        }
        table th, table td {
            font-size: 0.9rem;
            padding: 10px;
        }
    }
</style>
</head>

<body>

<!-- ===== NAVBAR ===== -->
<nav>
    <div class="logo">✈️ Smart Flight Finder</div>
    <ul>
        <li><a href="index.jsp">Home</a></li>
        <li><a href="#">Destinations</a></li>
        <li><a href="#">Deals</a></li>
        <li><a href="#">Contact</a></li>
    </ul>
</nav>

<!-- ===== HEADER ===== -->
<div class="header">
    <h1>Available Flights</h1>
    <p>
        <%= request.getAttribute("fromCity") %> → 
        <%= request.getAttribute("toCity") %> | 
        <%= request.getAttribute("date") %>
    </p>
</div>

<!-- ===== FLIGHT TABLE ===== -->
<div class="table-container">
    <%
        List<Flight> flights = (List<Flight>) request.getAttribute("flights");
        if (flights == null || flights.isEmpty()) {
    %>
        <div class="no-flights">😕 Sorry, no flights available for your search.</div>
    <%
        } else {
    %>
        <table>
            <thead>
                <tr>
                    <th>Airline</th>
                    <th>Departure Time</th>
                    <th>Price (₹)</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <% for (Flight flight : flights) { %>
                    <tr>
                        <td><%= flight.getAirline() %></td>
                      
                        <td>₹<%= flight.getPrice() %></td>
                        <td>
                            <form action="booking.jsp" method="get">
                                <input type="hidden" name="airline" value="<%= flight.getAirline() %>">
                              
                                <input type="hidden" name="price" value="<%= flight.getPrice() %>">
                                <input type="hidden" name="fromCity" value="<%= request.getAttribute("fromCity") %>">
                                <input type="hidden" name="toCity" value="<%= request.getAttribute("toCity") %>">
                                <button type="submit" class="btn">Book Now</button>
                            </form>
                        </td>
                    </tr>
                <% } %>
            </tbody>
        </table>
    <% } %>
</div>

<!-- ===== HOME BUTTON ===== -->
<a href="index.jsp" class="home-btn btn">← Back to Home</a>

<!-- ===== FOOTER ===== -->
<footer>
    <h3>Smart Flight Finder</h3>
    <p>✈ Simplifying travel. Connecting destinations.</p>
    <p>&copy; 2025 Smart Flight Finder | Designed with ❤️ by Sanju</p>
</footer>

</body>
</html>
