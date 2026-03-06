<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="utf-8">
        <title>Chọn ghế</title>
        <link href="bootstrap.min.css" rel="stylesheet" type="text/css"/>
        <style>
            body {
                font-family: 'Poppins', sans-serif;
                background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                display: flex;
                flex-direction: column;
                align-items: center;
                justify-content: flex-start;
                min-height: 100vh;
                color: #fff;
                margin: 0;
                padding: 0;           /* thay vì padding-top */
            }
            .navbar {
                width: 100%;
                background: linear-gradient(90deg, #1e1e1e, #343a40);
                padding: 12px 40px;
                box-shadow: 0 4px 10px rgba(0,0,0,0.25);
            }

            /* Brand logo */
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

            /* Nav link */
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

            /* Active link */
            .navbar-nav .nav-link.active {
                color: #ffc107 !important;
                font-weight: 600;
                border-bottom: 2px solid #ffc107;
            }

            /* Responsive fix for smaller screens */
            @media (max-width: 768px) {
                .navbar {
                    padding: 10px 20px;
                }
                .navbar-brand {
                    font-size: 1.3rem;
                }
                .navbar-nav .nav-link {
                    margin: 8px 0;
                }
            }

            .container {
                background: rgba(30, 30, 40, 0.9);
                border-radius: 15px;
                box-shadow: 0 8px 25px rgba(0, 0, 0, 0.4);
                padding: 25px 40px;
                width: 1080px;
                text-align: center;
            }

            h2 {
                color: #9fa8da;
                margin-bottom: 10px;
            }

            .screen {
                background: #2f2f3a;
                color: #fff;
                font-weight: bold;
                padding: 10px;
                border-radius: 10px;
                margin: 15px auto;
                width: 95%;
            }

            .seat-row {
                display: flex;
                justify-content: center;
                margin: 8px 0;
            }

            .seat {
                width: 53px;
                height: 45px;
                line-height: 44px;
                margin: 7px;
                border-radius: 8px;
                color: #fff;
                font-weight: 800;
                cursor: pointer;
                user-select: none;
                transition: transform 0.15s, background 0.2s;
                text-align: center;
            }

            .seat:hover {
                transform: scale(1.12);
                filter: brightness(1.2);
            }

            .seat.booked {
                background: #777;
                cursor: not-allowed;
            }

            .row-A .seat:not(.booked) {
                background: #4CAF50;
            }
            .row-B .seat:not(.booked) {
                background: #2196F3;
            }
            .row-C .seat:not(.booked) {
                background: #FF9800;
            }
            .row-D .seat:not(.booked) {
                background: #9C27B0;
            }
            .row-E .seat:not(.booked) {
                background: #E91E63;
            }
            .row-F .seat:not(.booked) {
                background: #795548;
            }

            .seat.booked {
                background: #777;
                cursor: not-allowed;
                pointer-events: none;
                color: #ccc;
            }

            #info {
                margin-top: 15px;
                font-size: 15px;
                color: #ddd;
            }

            .note {
                margin-top: 10px;
                font-size: 13px;
                color: #aaa;
            }

            button {
                margin-top: 18px;
                padding: 10px 0;
                width: 100%;
                background: linear-gradient(90deg, #6a5acd, #7b68ee);
                color: #fff;
                border: none;
                border-radius: 10px;
                font-weight: 600;
                cursor: pointer;
                transition: background 0.3s, transform 0.1s;
            }

            button:hover {
                background: linear-gradient(90deg, #7b68ee, #9370db);
                transform: scale(1.03);
            }

            button:disabled {
                background: #444;
                cursor: not-allowed;
                opacity: 0.6;
            }
            .room-title {
                display: inline-block;
                font-size: 20px;
                font-weight: bold;
                color: #2c3e50;
                background: linear-gradient(to right, #a8edea, #fed6e3);
                padding: 10px 18px;
                border-radius: 10px;
                box-shadow: 0 2px 5px rgba(0,0,0,0.15);
                margin-bottom: 1px;
                text-align: left;
                margin-right: 80%;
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
                        <li class="nav-item">
                            <a class="nav-link active" href="home">Home</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="logout">Logout</a>
                        </li>
                    </ul>
                </div>
            </div>
        </nav>
        <div class="container">           

            <c:if test="${empty seats}">
                <div style="margin-top:30px;color:#c00;">No seats to show. Please choose your room in advance</div>
            </c:if>

            <c:if test="${not empty seats}">               
                <form id="seatForm" action="booking" method="post">
                    <input type="hidden" name="showtimeId" value="${showtime.showtimeId}">
                    <input type="hidden" name="roomID" value="${roomID}">
                    <input type="hidden" name="seatNumber" id="selectedSeat">
                    <input type="hidden" name="movieID" value="${movieId}">
                    <c:forEach var="room" items="${Rooms}">
                        <c:if test="${room.roomID == roomID}">
                            <h3 class="room-title" style="text-align:center;">${room.roomName}</h3>
                        </c:if>
                    </c:forEach>

                    <a href="home" class="btn btn-danger">Back</a>
                    <h2>Select Seat</h2>
                    <div class="screen">SCREEN</div>
                    <%-- danh sách hàng cố định A..F (nếu phòng của bạn có khác, chỉnh chuỗi này) --%>
                    <c:set var="rowsString" value="A,B,C,D,E,F" />
                    <c:forEach var="row" items="${fn:split(rowsString, ',')}">
                        <div class="seat-row row-${row}">
                            <c:forEach var="s" items="${seats}">
                                <c:if test="${fn:startsWith(s.seatNumber, row)}">
                                    <c:set var="isBooked" value="${s.status == 'Booked' || s.status == 'booked'}" />
                                    <div class="seat ${isBooked ? 'booked' : ''}"
                                         title="Ghế ${s.seatNumber}" 
                                         data-seat="${s.seatNumber}"
                                         data-status="${s.status}"
                                         onclick="chooseSeat(this)">
                                        ${s.seatNumber}
                                    </div>
                                </c:if>
                            </c:forEach>
                        </div>
                    </c:forEach>

                    <div id="info">No seat selected!</div>
                    <div class="note">Click seat to select — gray seat is booked</div>
                    <button id="bookBtn" type="submit" disabled>Book Seat</button>
                </form>
            </c:if>
            <h2 style="color: red">${message}</h2>
        </div>
        <script>
            function chooseSeat(el) {
                const status = el.getAttribute('data-status');
                if (status && status.toLowerCase() === 'booked') {
                    alert('This seat has been booked!');
                    return;
                }

                // nếu đã chọn => bỏ chọn
                el.classList.toggle('selected');

                // lấy tất cả ghế đang được chọn
                const selectedSeats = Array.from(document.querySelectorAll('.seat.selected'))
                        .map(s => s.getAttribute('data-seat'));

                // cập nhật hidden input và info
                document.getElementById('selectedSeat').value = selectedSeats.join(',');
                if (selectedSeats.length > 0) {
                    document.getElementById('info').innerText = 'You have chosen seats: ' + selectedSeats.join(', ');
                    document.getElementById('bookBtn').disabled = false;
                } else {
                    document.getElementById('info').innerText = 'No seat selected!';
                    document.getElementById('bookBtn').disabled = true;
                }
            }
        </script>

        <script src="bootstrap.bundle.min.js" type="text/javascript"></script>
    </body>
</html>
