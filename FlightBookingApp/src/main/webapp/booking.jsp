<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Flight Booking | Smart Flight Finder</title>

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

    /* ===== MAIN SECTION ===== */
    .booking-container {
        margin: 150px auto;
        width: 90%;
        max-width: 800px;
        background: #fff;
        border-radius: 15px;
        box-shadow: 0 10px 40px rgba(0,0,0,0.2);
        padding: 40px;
        animation: fadeIn 1s ease;
    }

    h1 {
        text-align: center;
        color: #0d47a1;
        margin-bottom: 30px;
        font-weight: 700;
    }

    .flight-summary {
        background: linear-gradient(135deg, #0072ff, #00c3ff);
        color: white;
        border-radius: 10px;
        padding: 20px;
        margin-bottom: 30px;
    }

    .flight-summary h2 {
        margin-bottom: 10px;
    }

    .flight-summary p {
        font-size: 1rem;
        margin: 6px 0;
    }

    form {
        display: flex;
        flex-direction: column;
        gap: 20px;
    }

    label {
        font-weight: 600;
        color: #0d47a1;
        margin-bottom: 5px;
    }

    input, select {
        width: 100%;
        padding: 10px;
        border-radius: 8px;
        border: 1px solid #ccc;
        font-size: 1rem;
    }

    .btn {
        background: linear-gradient(135deg, #00c3ff, #0072ff);
        color: white;
        border: none;
        border-radius: 8px;
        padding: 12px;
        font-weight: 600;
        cursor: pointer;
        transition: 0.3s;
        width: 100%;
        font-size: 1.1rem;
    }

    .btn:hover {
        transform: scale(1.03);
        background: linear-gradient(135deg, #009edb, #005ed6);
    }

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

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(50px); }
        to { opacity: 1; transform: translateY(0); }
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

<!-- ===== BOOKING SECTION ===== -->
<div class="booking-container">
    <h1>Confirm Your Booking</h1>

    <div class="flight-summary">
        <h2>Flight Details</h2>
        <p><strong>From:</strong> <%= request.getParameter("fromCity") %></p>
        <p><strong>To:</strong> <%= request.getParameter("toCity") %></p>
        <p><strong>Airline:</strong> <%= request.getParameter("airline") %></p>
        <p><strong>Departure Time:</strong> <%= request.getParameter("time") %></p>
        <p><strong>Price:</strong> ₹<%= request.getParameter("price") %></p>
    </div>

    <form action="confirmBooking.jsp" method="post">
        <h2 style="color:#0d47a1;">Passenger Details</h2>

        <label for="name">Full Name</label>
        <input type="text" name="name" id="name" placeholder="Enter your name" required>

        <label for="email">Email</label>
        <input type="email" name="email" id="email" placeholder="Enter your email" required>

        <label for="phone">Phone Number</label>
        <input type="text" name="phone" id="phone" placeholder="Enter your phone number" required>

        <label for="gender">Gender</label>
        <select name="gender" id="gender" required>
            <option value="" disabled selected>Select gender</option>
            <option value="Male">Male</option>
            <option value="Female">Female</option>
            <option value="Other">Other</option>
        </select>

        <!-- Hidden flight details to send forward -->
        <input type="hidden" name="fromCity" value="<%= request.getParameter("fromCity") %>">
        <input type="hidden" name="toCity" value="<%= request.getParameter("toCity") %>">
        <input type="hidden" name="airline" value="<%= request.getParameter("airline") %>">
        <input type="hidden" name="time" value="<%= request.getParameter("time") %>">
        <input type="hidden" name="price" value="<%= request.getParameter("price") %>">

        <button type="submit" class="btn">Confirm Booking</button>
    </form>
</div>

<!-- ===== FOOTER ===== -->
<footer>
    <h3>Smart Flight Finder</h3>
    <p>✈ Simplifying travel. Connecting destinations.</p>
    <p>&copy; 2025 Smart Flight Finder | Designed with ❤️ by Sanju</p>
</footer>

</body>
</html>
