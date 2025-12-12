<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Smart Flight Finder | Explore the World</title>

<!-- Google Fonts -->
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">

<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: 'Poppins', sans-serif;
    }

    body {
        background-color: #f4f8fc;
        overflow-x: hidden;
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
        background: rgba(0, 0, 0, 0.6);
        backdrop-filter: blur(10px);
    }

    .logo {
        color: #00c3ff;
        font-size: 1.8rem;
        font-weight: 700;
        letter-spacing: 1px;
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

    /* ===== HERO SECTION ===== */
    .hero {
        height: 100vh;
        width: 100%;
        background: linear-gradient(rgba(0,0,0,0.55), rgba(0,0,0,0.55)),
                    url('https://images.unsplash.com/photo-1526772662000-3f88f10405ff?auto=format&fit=crop&w=1920&q=80')
                    center/cover no-repeat;
        display: flex;
        flex-direction: column;
        justify-content: center;
        align-items: center;
        text-align: center;
        color: white;
        padding: 0 20px;
    }

    .hero h1 {
        font-size: 3rem;
        font-weight: 700;
        animation: fadeInDown 1.2s ease;
    }

    .hero p {
        font-size: 1.2rem;
        margin: 10px 0 30px 0;
        color: #ddd;
        animation: fadeInUp 1.5s ease;
    }

    /* ===== SEARCH BOX ===== */
    .search-box {
        background: rgba(255, 255, 255, 0.95);
        border-radius: 15px;
        display: flex;
        flex-wrap: wrap;
        justify-content: center;
        align-items: center;
        gap: 15px;
        padding: 25px 40px;
        width: 80%;
        max-width: 950px;
        box-shadow: 0 8px 30px rgba(0, 0, 0, 0.3);
        animation: zoomIn 1.5s ease;
    }

    .search-box input {
        padding: 12px 15px;
        border-radius: 8px;
        border: 1px solid #ccc;
        outline: none;
        font-size: 1rem;
        width: 250px;
    }

    .search-box input:focus {
        border-color: #00c3ff;
        box-shadow: 0 0 6px rgba(0,195,255,0.4);
    }

    .search-box button {
        background: linear-gradient(135deg, #00c3ff, #0072ff);
        color: white;
        border: none;
        border-radius: 8px;
        padding: 12px 28px;
        font-size: 1rem;
        font-weight: 600;
        cursor: pointer;
        transition: 0.3s;
    }

    .search-box button:hover {
        transform: scale(1.05);
        background: linear-gradient(135deg, #009edb, #0064d8);
    }

    /* ===== DESTINATIONS SECTION ===== */
    .destinations {
        padding: 80px 100px;
        text-align: center;
    }

    .destinations h2 {
        font-size: 2.3rem;
        color: #222;
        margin-bottom: 50px;
    }

    .destination-grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
        gap: 30px;
    }

    .card {
        border-radius: 15px;
        overflow: hidden;
        position: relative;
        box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
        cursor: pointer;
        transition: transform 0.3s ease;
    }

    .card img {
        width: 100%;
        height: 300px;
        object-fit: cover;
        transition: 0.3s ease;
    }

    .card:hover img {
        transform: scale(1.1);
    }

    .card h3 {
        position: absolute;
        bottom: 15px;
        left: 15px;
        color: white;
        font-weight: 600;
        font-size: 1.4rem;
        text-shadow: 0 3px 10px rgba(0,0,0,0.7);
    }

    /* ===== FOOTER ===== */
    footer {
        background: #0b0b0b;
        color: #ccc;
        text-align: center;
        padding: 40px 0;
        margin-top: 50px;
    }

    footer h3 {
        color: #00c3ff;
        margin-bottom: 10px;
    }

    footer p {
        font-size: 0.95rem;
        color: #aaa;
    }

    /* ===== ANIMATIONS ===== */
    @keyframes fadeInDown {
        from { opacity: 0; transform: translateY(-50px); }
        to { opacity: 1; transform: translateY(0); }
    }

    @keyframes fadeInUp {
        from { opacity: 0; transform: translateY(50px); }
        to { opacity: 1; transform: translateY(0); }
    }

    @keyframes zoomIn {
        from { opacity: 0; transform: scale(0.8); }
        to { opacity: 1; transform: scale(1); }
    }

    @media (max-width: 768px) {
        nav {
            flex-direction: column;
            padding: 15px;
        }
        .hero h1 {
            font-size: 2rem;
        }
        .search-box {
            flex-direction: column;
            width: 90%;
        }
        .search-box input {
            width: 100%;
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

<!-- ===== HERO SECTION ===== -->
<section class="hero">
    <h1>Let's Travel The World Together 🌍</h1>
    <p>Discover flights, hotels, and vacation packages for your next adventure.</p>

    <form class="search-box" action="FlightSearchServlet" method="get">
        <input type="text" name="fromCity" placeholder="From (e.g., Pune)" required>
        <input type="text" name="toCity" placeholder="To (e.g., New Delhi)" required>
        <input type="date" name="date" required>
        <button type="submit">🔍 Search Flights</button>
    </form>
</section>

<!-- ===== TOP DESTINATIONS ===== -->
<section class="destinations">
    <h2>Top Destinations ✨</h2>
    <div class="destination-grid">
        <div class="card">
            <img src="https://images.unsplash.com/photo-1528909514045-2fa4ac7a08ba?auto=format&fit=crop&w=800&q=80" alt="Paris">
            <h3>Paris, France</h3>
        </div>
        <div class="card">
            <img src="https://images.unsplash.com/photo-1491553895911-0055eca6402d?auto=format&fit=crop&w=800&q=80" alt="Tokyo">
            <h3>Tokyo, Japan</h3>
        </div>
        <div class="card">
            <img src="https://images.unsplash.com/photo-1505761671935-60b3a7427bad?auto=format&fit=crop&w=800&q=80" alt="New York">
            <h3>New York, USA</h3>
        </div>
        <div class="card">
            <img src="https://images.unsplash.com/photo-1501785888041-af3ef285b470?auto=format&fit=crop&w=800&q=80" alt="Dubai">
            <h3>Dubai, UAE</h3>
        </div>
    </div>
</section>

<!-- ===== FOOTER ===== -->
<footer>
    <h3>Smart Flight Finder</h3>
    <p>✈ Bringing the world closer — one flight at a time.</p>
    <p>&copy; 2025 Smart Flight Finder | Designed with ❤️ by Sanju</p>
</footer>

</body>
</html>
