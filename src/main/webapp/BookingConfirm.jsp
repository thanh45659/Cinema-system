<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
    <head>
        <title>Booking Confirmation</title>
        <link href="bootstrap.min.css" rel="stylesheet" type="text/css"/>
        <style>
            body {
                font-family: 'Segoe UI', Arial, sans-serif;
                background: linear-gradient(135deg, #667eea, #764ba2);
                color: #fff;
                text-align: center;
                margin: 0;
                padding: 0;
            }
            .navbar {
                width: 100%;
                background: linear-gradient(90deg, #1e1e1e, #343a40);
                padding: 12px 40px;
                box-shadow: 0 4px 10px rgba(0,0,0,0.25);
            }
            .navbar-brand {
                font-size: 1.5rem;
                color: #ffc107 !important;
                letter-spacing: 1px;
                transition: 0.3s;
            }
            .navbar-brand:hover {
                color: #ffdf5d !important;
                transform: scale(1.05);
            }
            .navbar-nav .nav-link {
                color: #ddd !important;
                margin: 0 10px;
                font-weight: 500;
                transition: color 0.3s, transform 0.3s;
            }
            .navbar-nav .nav-link:hover {
                color: #ffc107 !important;
                transform: translateY(-2px);
            }
            .navbar-nav .nav-link.active {
                color: #ffc107 !important;
                font-weight: 600;
                border-bottom: 2px solid #ffc107;
            }
            .box {
                background: rgba(0, 0, 0, 0.7);
                padding: 30px 40px;
                border-radius: 16px;
                display: inline-block;
                min-width: 620px;
                box-shadow: 0 0 25px rgba(0,0,0,0.4);
                animation: fadeIn 0.5s ease;
                margin-top: 70px;
            }
            table {
                width: 100%;
                border-collapse: collapse;
                color: #fff;
                margin-top: 15px;
                border-radius: 10px;
                overflow: hidden;
            }
            th, td {
                padding: 10px;
                border-bottom: 1px solid #777;
                text-align: center;
            }
            th {
                background-color: #444;
                text-transform: uppercase;
                letter-spacing: 0.5px;
            }
            tfoot td {
                font-weight: bold;
                color: #FFD54F;
                background-color: #222;
            }
            .button-group {
                display: flex;
                justify-content: center;
                align-items: center;
                gap: 20px;
                margin-top: 25px;
                flex-wrap: nowrap;
            }
            .btn {
                padding: 10px 25px;
                border-radius: 8px;
                border: none;
                font-size: 16px;
                font-weight: 600;
                color: white;
                cursor: pointer;
                transition: all 0.2s ease;
            }
            .btn-confirm {
                background-color: #4CAF50;
            }
            .btn-confirm:hover {
                background-color: #45a049;
                transform: translateY(-2px);
            }
            .btn-cancel {
                background-color: #E53935;
            }
            .btn-cancel:hover {
                background-color: #c62828;
                transform: translateY(-2px);
            }
            .form-select {
                display: block;
                margin: 0 auto;
                width: 320px;
                background: linear-gradient(135deg, #a18cd1, #fbc2eb);
                color: #fff;
                font-weight: 600;
                border: 1px solid #555;
                border-radius: 10px;
                padding: 10px;
                text-align: center;
                box-shadow: 0 4px 10px rgba(0,0,0,0.3);
                transition: 0.3s;
            }
            .form-select option {
                background: #000;
                color: #fff;
            }
            .form-select:hover {
                border-color: #ffc107;
                transform: scale(1.03);
            }
            .form-select:focus {
                outline: 2px solid #ffc107;
            }
        </style>
    </head>
    <body>
        <nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow-sm mb-4">
            <div class="container-fluid">
                <a class="navbar-brand fw-bold text-uppercase" href="home">🎬 CinemaBooking</a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarMain">
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="collapse navbar-collapse justify-content-end" id="navbarMain">
                    <ul class="navbar-nav">
                        <li class="nav-item"><a class="nav-link active" href="home">Home</a></li>
                        <li class="nav-item"><a class="nav-link" href="logout">Logout</a></li>
                    </ul>
                </div>
            </div>
        </nav>

        <div class="box">
            <h2>Booking Confirmation</h2>
            <p>Movie: ${movieName}</p>
            <p>${roomName}</p>

            <table>
                <thead>
                    <tr>
                        <th>Seat</th>
                        <th>Price (VND)</th>
                    </tr>
                </thead>
                <tbody>
                    <c:set var="total" value="0" />
                    <c:forEach var="seat" items="${selectedSeats}">
                        <c:forEach var="s" items="${seats}">
                            <c:if test="${s.seatNumber eq seat}">
                                <tr>
                                    <td>${s.seatNumber}</td>
                                    <td>${s.price}</td>
                                </tr>
                                <c:set var="total" value="${total + s.price}" />
                            </c:if>
                        </c:forEach>
                    </c:forEach>
                </tbody>
                <tfoot>
                    <tr>
                        <td>Total Price</td>
                        <td>${total}</td>
                    </tr>
                </tfoot>
            </table>

            <form action="bookingconfirm" method="post">
                <input type="hidden" name="action" value="confirm">
                <input type="hidden" name="paymentMethodID" id="paymentMethodID">
                <input type="hidden" name="roomID" value="${roomID}">
                <input type="hidden" name="showtimeId" value="${showtime.showtimeId}">
                <input type="hidden" name="movieId" value="${movie.movieId}">
                <c:forEach var="seat" items="${selectedSeats}">
                    <input type="hidden" name="selectedSeats" value="${seat}">
                </c:forEach>
                <input type="hidden" name="total" value="${total}">

                <div class="my-3">
                    <select class="form-select" name="paymentMethodID" required  onchange="document.getElementById('paymentMethodID').value = this.value">
                        <option value="" disabled selected>--- Chọn phương thức ---</option>
                        <c:forEach var="pm" items="${listpaymentmethod}">
                            <option value="${pm.paymentMethodID}">${pm.methodName}</option>
                        </c:forEach>
                    </select>
                </div>
                <div class="button-group">
                    <button type="submit" class="btn btn-confirm">Confirm</button>
                    <a href="home" class="btn btn-cancel">Cancel</a>
                </div>
            </form>
            <h4 style="color: red">${error}</h4>
        </div>

        <script src="bootstrap.bundle.min.js" type="text/javascript"></script>
    </body>
</html>
