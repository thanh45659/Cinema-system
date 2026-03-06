<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %> 
<%@taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Booking History | Cinema Booking</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.min.css" rel="stylesheet"/>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
        <style>
            /* ===== THEME (GIỐNG PROFILE) ===== */
            :root {
                --bg1: #FDABDD;
                --bg2: #374A5A;
                --primary: #FDABDD;
                --card-bg: rgba(255, 255, 255, 0.95);
            }

            body {
                min-height: 100vh;
                background: radial-gradient(800px 400px at 20% 0%, rgba(253,171,221,0.25), transparent 60%),
                    radial-gradient(700px 350px at 80% 0%, rgba(55,74,90,0.20), transparent 60%),
                    linear-gradient(135deg, var(--bg1), var(--bg2));
                color: #f8fafc;
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            }

            /* ===== NAVBAR ===== */
            .navbar {
                background: linear-gradient(90deg, #374A5A, #FDABDD);
                border-bottom: 2px solid rgba(255,255,255,0.2);
                box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            }
            .navbar-brand {
                color: #fff !important;
                text-shadow: 0 1px 6px rgba(0,0,0,.4);
                font-weight: 700;
            }

            /* ===== CONTAINER ===== */
            .history-container {
                max-width: 1200px;
                margin: 2rem auto;
                padding: 0 1rem;
            }

            /* ===== TITLE ===== */
            .page-title {
                font-size: 3rem;
                font-weight: 900;
                text-align: center;
                background: linear-gradient(90deg, #fff, #ffe0f0, #ffd3ec, #fff);
                -webkit-background-clip: text;
                -webkit-text-fill-color: transparent;
                text-shadow: -1px -1px 1px rgba(255,255,255,.85);
                margin-bottom: 2rem;
            }

            /* ===== STATS CARDS ===== */
            .stats-grid {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
                gap: 1.5rem;
                margin-bottom: 2rem;
            }

            .stat-card {
                background: var(--card-bg);
                border-radius: 15px;
                padding: 1.5rem;
                box-shadow: 0 8px 20px rgba(0,0,0,0.1);
                text-align: center;
                transition: transform 0.3s ease;
            }

            .stat-card:hover {
                transform: translateY(-5px);
            }

            .stat-card i {
                font-size: 2.5rem;
                margin-bottom: 0.5rem;
            }

            .stat-card.total i { color: #667eea; }
            .stat-card.paid i { color: #10b981; }
            .stat-card.pending i { color: #f59e0b; }
            .stat-card.cancelled i { color: #ef4444; }

            .stat-card h3 {
                color: #64748b;
                font-size: 0.9rem;
                text-transform: uppercase;
                letter-spacing: 1px;
                margin-bottom: 0.5rem;
            }

            .stat-card .value {
                font-size: 2rem;
                font-weight: 700;
                color: #1e293b;
            }

            /* ===== BOOKING CARD ===== */
            .booking-card {
                background: var(--card-bg);
                border-radius: 20px;
                padding: 1.5rem;
                margin-bottom: 1.5rem;
                box-shadow: 0 10px 30px rgba(0,0,0,0.15);
                display: flex;
                gap: 1.5rem;
                transition: transform 0.3s ease, box-shadow 0.3s ease;
                animation: fadeInUp 0.5s ease-out backwards;
            }

            .booking-card:nth-child(1) { animation-delay: 0.1s; }
            .booking-card:nth-child(2) { animation-delay: 0.2s; }
            .booking-card:nth-child(3) { animation-delay: 0.3s; }
            .booking-card:nth-child(4) { animation-delay: 0.4s; }

            @keyframes fadeInUp {
                from {
                    opacity: 0;
                    transform: translateY(20px);
                }
                to {
                    opacity: 1;
                    transform: translateY(0);
                }
            }

            .booking-card:hover {
                transform: translateY(-5px);
                box-shadow: 0 15px 40px rgba(0,0,0,0.2);
            }

            /* ===== POSTER ===== */
            .booking-poster {
                width: 150px;
                height: 200px;
                object-fit: cover;
                border-radius: 12px;
                box-shadow: 0 4px 12px rgba(0,0,0,0.2);
            }

            /* ===== BOOKING INFO ===== */
            .booking-info {
                flex: 1;
                display: flex;
                flex-direction: column;
                gap: 0.8rem;
            }

            .booking-title {
                font-size: 1.5rem;
                font-weight: 700;
                color: #1e293b;
                margin: 0;
            }

            .booking-detail {
                display: flex;
                align-items: center;
                gap: 0.5rem;
                color: #64748b;
                font-size: 0.95rem;
            }

            .booking-detail i {
                color: var(--primary);
                width: 20px;
            }

            /* ===== STATUS BADGE ===== */
            .status-badge {
                display: inline-block;
                padding: 0.4rem 1rem;
                border-radius: 20px;
                font-size: 0.85rem;
                font-weight: 700;
                text-transform: uppercase;
                letter-spacing: 0.5px;
            }

            .status-paid {
                background: linear-gradient(135deg, #10b981, #059669);
                color: white;
            }

            .status-pending {
                background: linear-gradient(135deg, #f59e0b, #d97706);
                color: white;
            }

            .status-cancelled {
                background: linear-gradient(135deg, #ef4444, #dc2626);
                color: white;
            }

            /* ===== TOTAL AMOUNT ===== */
            .booking-total {
                font-size: 1.3rem;
                font-weight: 700;
                color: #059669;
                text-align: right;
            }

            /* ===== EMPTY STATE ===== */
            .empty-state {
                text-align: center;
                padding: 4rem 2rem;
                background: var(--card-bg);
                border-radius: 20px;
                box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            }

            .empty-state i {
                font-size: 5rem;
                color: var(--primary);
                margin-bottom: 1rem;
            }

            .empty-state h3 {
                color: #1e293b;
                margin-bottom: 1rem;
            }

            .empty-state p {
                color: #64748b;
                margin-bottom: 2rem;
            }

            /* ===== BUTTON ===== */
            .btn-back {
                display: inline-flex;
                align-items: center;
                gap: 0.5rem;
                padding: 0.8rem 1.5rem;
                background: linear-gradient(135deg, var(--bg2), #2d3e4e);
                color: white;
                border-radius: 12px;
                text-decoration: none;
                font-weight: 600;
                transition: all 0.3s ease;
                box-shadow: 0 4px 12px rgba(55,74,90,0.4);
            }

            .btn-back:hover {
                transform: translateY(-2px);
                box-shadow: 0 8px 20px rgba(55,74,90,0.5);
                color: white;
            }

            /* ===== RESPONSIVE ===== */
            @media (max-width: 768px) {
                .booking-card {
                    flex-direction: column;
                    align-items: center;
                    text-align: center;
                }

                .booking-poster {
                    width: 100%;
                    max-width: 200px;
                    height: 250px;
                }

                .booking-total {
                    text-align: center;
                }

                .page-title {
                    font-size: 2rem;
                }
            }
        </style>
    </head>
    <body>
        <!-- NAVBAR -->
        <nav class="navbar navbar-expand-lg navbar-dark">
            <div class="container">
                <a class="navbar-brand" href="home">🎬 CinemaBooking</a>
            </div>
        </nav>

        <div class="history-container">
            <h1 class="page-title">📜 Booking History</h1>

            <!-- STATISTICS CARDS -->
            <div class="stats-grid">
                <div class="stat-card total">
                    <i class="bi bi-ticket-perforated"></i>
                    <h3>Total Bookings</h3>
                    <div class="value">${totalBookings}</div>
                </div>
                <div class="stat-card paid">
                    <i class="bi bi-check-circle"></i>
                    <h3>Paid</h3>
                    <div class="value">${paidCount}</div>
                </div>
                <div class="stat-card pending">
                    <i class="bi bi-hourglass-split"></i>
                    <h3>Pending</h3>
                    <div class="value">${pendingCount}</div>
                </div>
                <div class="stat-card cancelled">
                    <i class="bi bi-x-circle"></i>
                    <h3>Cancelled</h3>
                    <div class="value">${cancelledCount}</div>
                </div>
            </div>

            <!-- Nếu có booking -->
            <c:if test="${not empty bookingHistory}">
                <c:forEach items="${bookingHistory}" var="booking">
                    <!-- Lấy thông tin từ BookingDetail đầu tiên -->
                    <c:if test="${not empty booking.bookingDetails}">
                        <c:set var="firstDetail" value="${booking.bookingDetails[0]}" />
                        
                        <div class="booking-card">
                            <!-- Poster từ Movie trong Showtime -->
                            <img src="${firstDetail.showtime.movieId.poster}" 
                                 alt="${firstDetail.showtime.movieId.title}" 
                                 class="booking-poster"
                                 onerror="this.src='images/default-movie.jpg'">

                            <!-- Thông tin booking -->
                            <div class="booking-info">
                                <h3 class="booking-title">${firstDetail.showtime.movieId.title}</h3>

                                <div class="booking-detail">
                                    <i class="bi bi-calendar-event"></i>
                                    <span>
                                        <fmt:formatDate value="${firstDetail.showtime.startTime}" pattern="dd/MM/yyyy HH:mm" />
                                    </span>
                                </div>

                                <div class="booking-detail">
                                    <i class="bi bi-door-open"></i>
                                    <span>Room ${firstDetail.showtime.roomId}</span>
                                </div>

                                <div class="booking-detail">
                                    <i class="bi bi-grid-3x3"></i>
                                    <span>Seats: 
                                        <c:forEach items="${booking.bookingDetails}" var="detail" varStatus="status">
                                            ${detail.seat.seatNumber}<c:if test="${!status.last}">, </c:if>
                                        </c:forEach>
                                    </span>
                                </div>

                                <div class="booking-detail">
                                    <i class="bi bi-credit-card"></i>
                                    <span>
                                        <c:choose>
                                            <c:when test="${not empty booking.paymentMethod}">
                                                ${booking.paymentMethod.methodName}
                                            </c:when>
                                            <c:otherwise>
                                                N/A
                                            </c:otherwise>
                                        </c:choose>
                                    </span>
                                </div>

                                <div class="booking-detail">
                                    <i class="bi bi-clock"></i>
                                    <span>
                                        Booked: <fmt:formatDate value="${booking.bookingDate}" pattern="dd/MM/yyyy HH:mm" />
                                    </span>
                                </div>

                                <div>
                                    <c:choose>
                                        <c:when test="${booking.status eq 'Paid'}">
                                            <span class="status-badge status-paid">
                                                <i class="bi bi-check-circle"></i> Paid
                                            </span>
                                        </c:when>
                                        <c:when test="${booking.status eq 'Pending'}">
                                            <span class="status-badge status-pending">
                                                <i class="bi bi-hourglass-split"></i> Pending
                                            </span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="status-badge status-cancelled">
                                                <i class="bi bi-x-circle"></i> Cancelled
                                            </span>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </div>

                            <!-- Tổng tiền -->
                            <div class="booking-total">
                                <fmt:formatNumber value="${booking.totalAmount}" type="number" groupingUsed="true" />₫
                            </div>
                        </div>
                    </c:if>
                </c:forEach>
            </c:if>

            <!-- Nếu không có booking -->
            <c:if test="${empty bookingHistory}">
                <div class="empty-state">
                    <i class="bi bi-calendar-x"></i>
                    <h3>No Booking History</h3>
                    <p>You haven't made any bookings yet. Start exploring movies!</p>
                    <a href="home" class="btn-back">
                        <i class="bi bi-film"></i> Browse Movies
                    </a>
                </div>
            </c:if>

            <!-- Nút quay lại -->
            <div class="text-center mt-4">
                <a href="home" class="btn-back">
                    <i class="bi bi-arrow-left-circle"></i> Back to Home
                </a>
            </div>
        </div>

        <!-- Toast Container - HIỂN THỊ SUCCESS MESSAGE -->
        <c:if test="${not empty sessionScope.success}">
            <div class="position-fixed top-0 end-0 p-3" style="z-index: 9999">
                <div id="successToast" class="toast align-items-center text-white bg-success border-0" role="alert" aria-live="assertive" aria-atomic="true">
                    <div class="d-flex">
                        <div class="toast-body">
                            <i class="bi bi-check-circle-fill me-2"></i>
                            ${sessionScope.success}
                        </div>
                        <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast" aria-label="Close"></button>
                    </div>
                </div>
            </div>
        </c:if>

        <!-- Toast Container - HIỂN THỊ MESSAGE (PENDING, INFO) -->
        <c:if test="${not empty sessionScope.message}">
            <div class="position-fixed top-0 end-0 p-3" style="z-index: 9999">
                <div id="messageToast" class="toast align-items-center text-white bg-info border-0" role="alert" aria-live="assertive" aria-atomic="true">
                    <div class="d-flex">
                        <div class="toast-body">
                            <i class="bi bi-info-circle-fill me-2"></i>
                            ${sessionScope.message}
                        </div>
                        <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast" aria-label="Close"></button>
                    </div>
                </div>
            </div>
        </c:if>

        <!-- Script Bootstrap -->
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
        
        <!-- Script Toast - HIỂN THỊ SUCCESS -->
        <c:if test="${not empty sessionScope.success}">
            <script>
                window.addEventListener('load', function() {
                    var toastEl = document.getElementById('successToast');
                    if (toastEl) {
                        var toast = new bootstrap.Toast(toastEl, {
                            autohide: true,
                            delay: 4000
                        });
                        toast.show();
                        console.log('✅ Success Toast hiển thị!');
                    }
                });
            </script>
            <c:remove var="success" scope="session" />
        </c:if>

        <!-- Script Toast - HIỂN THỊ MESSAGE -->
        <c:if test="${not empty sessionScope.message}">
            <script>
                window.addEventListener('load', function() {
                    var toastEl = document.getElementById('messageToast');
                    if (toastEl) {
                        var toast = new bootstrap.Toast(toastEl, {
                            autohide: true,
                            delay: 4000
                        });
                        toast.show();
                        console.log('✅ Message Toast hiển thị!');
                    }
                });
            </script>
            <c:remove var="message" scope="session" />
        </c:if>
    </body>
</html>