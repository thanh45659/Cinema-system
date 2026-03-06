<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sơ đồ ghế - CinemaBooking</title>
    <link href="bootstrap.min.css" rel="stylesheet" type="text/css"/>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css">

    <style>
        /* ===== THEME: Lavender Rose → Oxford Blue ===== */
        :root {
            --bg1: #FDABDD;
            --bg2: #374A5A;
            --primary: #FDABDD;
        }

        html body {
            min-height: 100vh;
            background: 
                radial-gradient(800px 400px at 20% 0%, rgba(253,171,221,0.25), transparent 60%),
                radial-gradient(700px 350px at 80% 0%, rgba(55,74,90,0.20), transparent 60%),
                linear-gradient(135deg, var(--bg1), var(--bg2));
            color: #f8fafc;
            padding-bottom: 50px;
        }

        /* ===== NAVBAR ===== */
        .navbar {
            background: linear-gradient(90deg, #374A5A, #FDABDD);
            border-bottom: 2px solid rgba(255,255,255,0.2);
        }
        .navbar-brand {
            color: #fff !important;
            text-shadow: 0 1px 6px rgba(0,0,0,.4);
        }
        .navbar-nav .nav-link {
            color: #f8fafc !important;
            font-weight: 500;
            margin-left: 1rem;
            transition: color .25s ease, transform .25s ease;
        }
        .navbar-nav .nav-link:hover {
            color: #FDABDD !important;
            transform: translateY(-1px);
        }

        .container {
            max-width: 1400px;
            margin-top: 30px;
        }

        /* ===== PAGE HEADER ===== */
        .page-header {
            text-align: center;
            margin-bottom: 30px;
        }

        .page-title {
            color: #FDABDD;
            font-size: 32px;
            font-weight: 700;
            letter-spacing: 0.5px;
            text-shadow: 0 2px 8px rgba(253, 171, 221, 0.3);
            margin-bottom: 15px;
        }

        /* ===== MOVIE INFO HEADER ===== */
        .movie-info-header {
            background: rgba(40, 40, 43, 0.95);
            backdrop-filter: blur(10px);
            padding: 20px;
            margin: 0 auto 25px;
            max-width: 800px;
            border-radius: 16px;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.3);
            border: 2px solid rgba(253, 171, 221, 0.3);
        }

        .movie-info-header h3 {
            margin: 0;
            color: #FDABDD;
            font-size: 24px;
            font-weight: 600;
        }

        /* ===== NAVIGATION BUTTONS ===== */
        .back-navigation {
            display: flex;
            justify-content: center;
            gap: 15px;
            margin-bottom: 25px;
            flex-wrap: wrap;
        }

        .back-btn {
            background: rgba(60, 60, 65, 0.6);
            border: 2px solid rgba(139, 158, 255, 0.15);
            color: #e0e0e0;
            padding: 10px 20px;
            border-radius: 12px;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }

        .back-btn:hover {
            background: rgba(60, 60, 65, 0.8);
            border-color: rgba(139, 158, 255, 0.5);
            color: #fff;
            transform: translateY(-2px);
        }

        .back-btn-primary {
            background: linear-gradient(135deg, #FDABDD, #374A5A);
            border: none;
        }

        .back-btn-primary:hover {
            background: linear-gradient(135deg, #f8b2ce, #4a5d6e);
            box-shadow: 0 8px 25px rgba(253, 171, 221, 0.35);
        }

        /* ===== MESSAGES ===== */
        .message {
            padding: 15px 20px;
            margin: 0 auto 25px;
            max-width: 600px;
            border-radius: 12px;
            font-weight: 600;
            animation: slideDown 0.4s ease;
        }

        .message.success {
            background: rgba(16, 185, 129, 0.2);
            color: #86efac;
            border: 2px solid rgba(16, 185, 129, 0.4);
        }

        .message.error {
            background: rgba(220, 38, 38, 0.2);
            color: #fca5a5;
            border: 2px solid rgba(220, 38, 38, 0.4);
        }

        /* ===== LEGEND ===== */
        .legend {
            display: flex;
            justify-content: center;
            gap: 30px;
            margin-bottom: 30px;
            flex-wrap: wrap;
        }

        .legend-item {
            display: flex;
            align-items: center;
            gap: 10px;
            background: rgba(60, 60, 65, 0.6);
            padding: 10px 20px;
            border-radius: 12px;
            border: 2px solid rgba(139, 158, 255, 0.15);
        }

        .legend-box {
            width: 30px;
            height: 30px;
            border-radius: 6px;
        }

        .legend-box.available {
            background: linear-gradient(135deg, #10b981, #059669);
        }

        .legend-box.booked {
            background: linear-gradient(135deg, #ef4444, #dc2626);
        }

        /* ===== SCREEN ===== */
        .screen-container {
            display: flex;
            flex-direction: column;
            align-items: center;
            margin-bottom: 40px;
        }

        .screen-label {
            color: #FDABDD;
            font-weight: 600;
            font-size: 16px;
            margin-bottom: 10px;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .screen {
            width: 70%;
            max-width: 800px;
            height: 15px;
            background: linear-gradient(135deg, #FDABDD, #374A5A);
            border-radius: 100px;
            box-shadow: 0 8px 30px rgba(253, 171, 221, 0.4);
            position: relative;
        }

        /* ===== SEAT AREA ===== */
        .seat-area {
            display: flex;
            flex-direction: column;
            align-items: center;
            gap: 12px;
            margin-bottom: 40px;
        }

        .row {
            display: flex;
            justify-content: center;
            gap: 12px;
        }

        .seat {
            width: 50px;
            height: 50px;
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 700;
            font-size: 14px;
            cursor: pointer;
            transition: all 0.3s ease;
            border: 2px solid transparent;
        }

        .seat.available {
            background: linear-gradient(135deg, #10b981, #059669);
            color: white;
        }

        .seat.available:hover {
            transform: scale(1.15);
            box-shadow: 0 8px 20px rgba(16, 185, 129, 0.4);
        }

        .seat.booked {
            background: linear-gradient(135deg, #ef4444, #dc2626);
            color: white;
            cursor: not-allowed;
            opacity: 0.7;
        }

        .seat.selected {
            border: 3px solid #FDABDD;
            box-shadow: 0 0 20px rgba(253, 171, 221, 0.6);
            transform: scale(1.1);
        }

        /* ===== MAIN CONTAINER ===== */
        .main-container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(350px, 1fr));
            gap: 25px;
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 20px;
        }

        /* ===== INFO BOX ===== */
        .info-box {
            background: rgba(40, 40, 43, 0.95);
            backdrop-filter: blur(10px);
            padding: 30px;
            border-radius: 16px;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.3);
            border: 2px solid rgba(139, 158, 255, 0.15);
        }

        .info-box h3 {
            text-align: center;
            color: #FDABDD;
            margin-bottom: 20px;
            font-size: 20px;
            font-weight: 700;
        }

        .info-box p {
            font-size: 15px;
            margin: 12px 0;
            color: #e0e0e0;
            display: flex;
            justify-content: space-between;
            padding: 10px;
            background: rgba(60, 60, 65, 0.4);
            border-radius: 8px;
        }

        .info-box p strong {
            color: #FDABDD;
        }

        .info-box p span {
            font-weight: 600;
        }

        /* ===== UPDATE FORM ===== */
        .update-form {
            background: rgba(40, 40, 43, 0.95);
            backdrop-filter: blur(10px);
            padding: 30px;
            border-radius: 16px;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.3);
            border: 2px solid rgba(139, 158, 255, 0.15);
            display: none;
        }

        .update-form.active {
            display: block;
            animation: slideUp 0.4s ease;
        }

        .update-form h3 {
            text-align: center;
            color: #FDABDD;
            margin-bottom: 20px;
            font-size: 20px;
            font-weight: 700;
        }

        .form-group {
            margin: 15px 0;
        }

        .form-group label {
            display: block;
            font-weight: 600;
            margin-bottom: 8px;
            color: #e0e0e0;
        }

        .form-group input,
        .form-group select {
            width: 100%;
            padding: 12px 16px;
            background: rgba(60, 60, 65, 0.6);
            border: 2px solid rgba(139, 158, 255, 0.15);
            border-radius: 10px;
            color: #e0e0e0;
            font-size: 14px;
            transition: all 0.3s ease;
            box-sizing: border-box;
        }

        .form-group input:focus,
        .form-group select:focus {
            outline: none;
            border-color: rgba(253, 171, 221, 0.5);
            background: rgba(60, 60, 65, 0.8);
            box-shadow: 0 0 0 3px rgba(253, 171, 221, 0.1);
        }

        .form-group select option {
            background: #2a2a2d;
            color: #e0e0e0;
        }

        .btn-group {
            display: flex;
            gap: 12px;
            margin-top: 25px;
        }

        .btn {
            flex: 1;
            padding: 12px 20px;
            border: none;
            border-radius: 10px;
            cursor: pointer;
            font-weight: 700;
            font-size: 15px;
            transition: all 0.3s ease;
        }

        .btn-update {
            background: linear-gradient(135deg, #10b981, #059669);
            color: white;
        }

        .btn-update:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(16, 185, 129, 0.35);
        }

        .btn-cancel {
            background: rgba(60, 60, 65, 0.6);
            border: 2px solid rgba(139, 158, 255, 0.15);
            color: #e0e0e0;
        }

        .btn-cancel:hover {
            background: rgba(60, 60, 65, 0.8);
            border-color: rgba(139, 158, 255, 0.5);
            transform: translateY(-2px);
        }

        /* ===== ANIMATIONS ===== */
        @keyframes slideDown {
            from { opacity: 0; transform: translateY(-20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        @keyframes slideUp {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        /* ===== RESPONSIVE ===== */
        @media (max-width: 768px) {
            .page-title {
                font-size: 26px;
            }

            .movie-info-header {
                padding: 15px;
                margin: 0 10px 20px;
            }

            .movie-info-header h3 {
                font-size: 20px;
            }

            .back-navigation {
                flex-direction: column;
                padding: 0 10px;
            }

            .back-btn {
                width: 100%;
                justify-content: center;
            }

            .screen {
                width: 85%;
            }

            .seat {
                width: 42px;
                height: 42px;
                font-size: 12px;
            }

            .row {
                gap: 8px;
            }

            .seat-area {
                gap: 8px;
            }

            .main-container {
                grid-template-columns: 1fr;
                padding: 0 10px;
            }

            .info-box,
            .update-form {
                padding: 20px;
            }
        }

        @media (max-width: 480px) {
            .page-title {
                font-size: 22px;
            }

            .seat {
                width: 36px;
                height: 36px;
                font-size: 11px;
            }

            .row {
                gap: 6px;
            }

            .legend {
                gap: 15px;
            }

            .legend-item {
                padding: 8px 15px;
                font-size: 13px;
            }

            .legend-box {
                width: 25px;
                height: 25px;
            }
        }
    </style>

    <script>
        let selectedSeat = null;

        function selectSeat(seatId, roomId, seatNumber, price, status) {
            const seatElement = event.currentTarget;

            // Bỏ chọn ghế cũ
            if (selectedSeat) {
                selectedSeat.classList.remove('selected');
            }

            // Chọn ghế mới
            seatElement.classList.add('selected');
            selectedSeat = seatElement;

            // Hiển thị thông tin
            document.getElementById("info-room").innerText = roomId;
            document.getElementById("info-seat").innerText = seatNumber;
            document.getElementById("info-price").innerText = price + " VNĐ";
            document.getElementById("info-status").innerText = status;

            // Hiển thị form update
            const updateForm = document.getElementById("updateForm");
            updateForm.classList.add('active');

            // Điền dữ liệu vào form
            document.getElementById("update-roomid").value = roomId;
            document.getElementById("update-seatid").value = seatId;
            document.getElementById("update-price").value = price;
            document.getElementById("update-status").value = status;
        }

        function cancelUpdate() {
            document.getElementById("updateForm").classList.remove('active');
            if (selectedSeat) {
                selectedSeat.classList.remove('selected');
                selectedSeat = null;
            }
        }

        function confirmUpdate() {
            if (confirm('Bạn có chắc muốn cập nhật ghế này?')) {
                document.getElementById("seatUpdateForm").submit();
            }
        }
    </script>
</head>

<body>
    <%
        String success = (String) session.getAttribute("success");
        String error = (String) session.getAttribute("error");
        if (success != null) {
            session.removeAttribute("success");
        }
        if (error != null) {
            session.removeAttribute("error");
        }
    %>

    <!-- ===== NAVBAR ===== -->
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow-sm">
        <div class="container">
            <a class="navbar-brand fw-bold" href="home">🎬 CinemaBooking</a>

            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarMain">
                <span class="navbar-toggler-icon"></span>
            </button>

            <div class="collapse navbar-collapse" id="navbarMain">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item">
                        <a class="nav-link" href="admin">Admin Dashboard</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="home">Home</a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container">
        <!-- Page Header -->
        <div class="page-header">
            <h1 class="page-title">
                <i class="bi bi-grid-3x3-gap-fill"></i> Sơ đồ ghế phòng ${roomid}
            </h1>
        </div>

        <!-- Movie Info -->
        <c:if test="${not empty movieName}">
            <div class="movie-info-header">
                <h3><i class="bi bi-film"></i> ${movieName}</h3>
            </div>
        </c:if>

        <!-- Navigation Buttons -->
        <div class="back-navigation">
            <a href="selectroommanage" class="back-btn">
                <i class="bi bi-arrow-left-circle-fill"></i>
                Chọn phòng khác
            </a>
            <c:if test="${not empty movieid && movieid > 0}">
                <a href="movie?roomid=${roomid}" class="back-btn back-btn-primary">
                    <i class="bi bi-arrow-left-circle-fill"></i>
                    Chọn phim khác
                </a>
            </c:if>
        </div>

        <!-- Messages -->
        <% if (success != null) { %>
        <div class="message success">
            <i class="bi bi-check-circle-fill"></i> <%= success %>
        </div>
        <% } %>
        <% if (error != null) { %>
        <div class="message error">
            <i class="bi bi-exclamation-triangle-fill"></i> <%= error %>
        </div>
        <% } %>

        <!-- Legend -->
        <div class="legend">
            <div class="legend-item">
                <div class="legend-box available"></div>
                <span>Có thể đặt</span>
            </div>
            <div class="legend-item">
                <div class="legend-box booked"></div>
                <span>Đã đặt</span>
            </div>
        </div>

        <!-- Screen -->
        <div class="screen-container">
            <div class="screen-label">
                <i class="bi bi-display"></i> Màn hình
            </div>
            <div class="screen"></div>
        </div>

        <!-- Seat Area -->
        <div class="seat-area">
            <c:set var="count" value="0" />
            <div class="row">
                <c:forEach var="s" items="${listSeat}" varStatus="loop">
                    <div 
                        class="seat ${s.booked eq 'Booked' ? 'booked' : 'available'}"
                        onclick="selectSeat('${s.seatId}', '${s.roomid}', '${s.seatNumber}', '${s.price}', '${s.booked}')">
                        ${s.seatNumber}
                    </div>

                    <c:set var="count" value="${count + 1}" />

                    <c:if test="${count % 10 == 0 && !loop.last}">
                    </div><div class="row">
                    </c:if>

                    <c:if test="${loop.last && count % 10 == 5}">
                    </div><div class="row" style="justify-content:center;">
                    </c:if>
                </c:forEach>
            </div>
        </div>

        <!-- Main Container -->
        <div class="main-container">
            <!-- Info Box -->
            <div class="info-box">
                <h3><i class="bi bi-info-circle-fill"></i> Thông tin ghế</h3>
                <p>
                    <strong>Phòng:</strong>
                    <span id="info-room">---</span>
                </p>
                <p>
                    <strong>Ghế:</strong>
                    <span id="info-seat">---</span>
                </p>
                <p>
                    <strong>Giá:</strong>
                    <span id="info-price">---</span>
                </p>
                <p>
                    <strong>Trạng thái:</strong>
                    <span id="info-status">---</span>
                </p>
            </div>

            <!-- Update Form -->
            <div class="update-form" id="updateForm">
                <h3><i class="bi bi-pencil-square"></i> Cập nhật ghế</h3>
                <form id="seatUpdateForm" action="seat" method="post">
                    <input type="hidden" name="action" value="update">
                    <input type="hidden" name="roomid" id="update-roomid">
                    <input type="hidden" name="seatid" id="update-seatid">
                    <input type="hidden" name="movieid" value="${movieid}">
                    <input type="hidden" name="showtimeid" value="${showtimeid}">

                    <div class="form-group">
                        <label><i class="bi bi-cash"></i> Giá (VNĐ):</label>
                        <input type="number" name="price" id="update-price" required min="0" step="1000">
                    </div>

                    <div class="form-group">
                        <label><i class="bi bi-bookmark-check"></i> Trạng thái:</label>
                        <select name="status" id="update-status" required>
                            <option value="Available">Có thể đặt</option>
                            <option value="Booked">Đã đặt</option>
                        </select>
                    </div>

                    <div class="btn-group">
                        <button type="button" class="btn btn-update" onclick="confirmUpdate()">
                            <i class="bi bi-check-circle"></i> Cập nhật
                        </button>
                        <button type="button" class="btn btn-cancel" onclick="cancelUpdate()">
                            <i class="bi bi-x-circle"></i> Hủy
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <script src="bootstrap.bundle.min.js" type="text/javascript"></script>
</body>
</html>