<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Sơ đồ ghế</title>

    <style>
        body { 
            font-family: Arial, sans-serif; 
            text-align: center; 
            background-color: #f4f4f4;
        }

        h2 {
            color: #333;
            margin-top: 30px;
        }

        /* Nút quay lại */
        .back-navigation {
            margin: 20px auto;
            display: flex;
            justify-content: center;
            gap: 15px;
        }

        .back-btn {
            padding: 10px 25px;
            background-color: #6c757d;
            color: white;
            text-decoration: none;
            border-radius: 6px;
            font-weight: bold;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }

        .back-btn:hover {
            background-color: #545b62;
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0,0,0,0.2);
        }

        .back-btn-primary {
            background-color: #007bff;
        }

        .back-btn-primary:hover {
            background-color: #0056b3;
        }

        /* Icon mũi tên */
        .arrow {
            font-size: 16px;
        }

        /* Thanh màn hình */
        .screen {
            margin: 30px auto 10px auto;
            width: 60%;
            height: 15px;
            background-color: #888;
            border-radius: 8px;
            position: relative;
        }
        .screen::before {
            content: "Màn hình";
            display: block;
            position: absolute;
            top: -25px;
            width: 100%;
            text-align: center;
            color: #333;
            font-weight: bold;
        }

        /* Vùng chứa toàn bộ ghế */
        .seat-area {
            display: flex;
            flex-direction: column;
            align-items: center;
            margin-top: 30px;
            gap: 8px;
        }

        /* Một hàng ghế */
        .row {
            display: flex;
            justify-content: center;
            gap: 8px;
        }

        /* Ô ghế */
        .seat {
            width: 50px;
            height: 50px;
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
            font-size: 15px;
            cursor: pointer;
            color: #000;
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }

        /* Trạng thái ghế */
        .available { background-color: #7CFC00; }   /* xanh lá */
        .booked { background-color: #FF6961; cursor: not-allowed; } /* đỏ */
        .broken { background-color: #FFA500; }      /* cam */

        /* Hover hiệu ứng */
        .seat:hover:not(.booked) {
            transform: scale(1.1);
            box-shadow: 0 0 10px rgba(0,0,0,0.2);
        }

        /* Ghế được chọn */
        .seat.selected {
            border: 3px solid #0066ff;
            box-shadow: 0 0 15px rgba(0,102,255,0.5);
        }

        /* Container chính */
        .main-container {
            display: flex;
            justify-content: center;
            gap: 30px;
            margin-top: 30px;
            flex-wrap: wrap;
        }

        /* Hộp thông tin */
        .info-box {
            background-color: #fff;
            padding: 20px 30px;
            border-radius: 10px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.2);
            text-align: left;
            min-width: 300px;
        }

        .info-box h3 {
            text-align: center;
            color: #333;
            margin-bottom: 15px;
        }

        .info-box p {
            font-size: 16px;
            margin: 10px 0;
        }

        /* Form update */
        .update-form {
            background-color: #fff;
            padding: 20px 30px;
            border-radius: 10px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.2);
            text-align: left;
            min-width: 300px;
            display: none;
        }

        .update-form.active {
            display: block;
        }

        .update-form h3 {
            text-align: center;
            color: #333;
            margin-bottom: 15px;
        }

        .form-group {
            margin: 15px 0;
        }

        .form-group label {
            display: block;
            font-weight: bold;
            margin-bottom: 5px;
            color: #555;
        }

        .form-group input,
        .form-group select {
            width: 100%;
            padding: 8px 12px;
            border: 2px solid #ddd;
            border-radius: 5px;
            font-size: 14px;
            box-sizing: border-box;
        }

        .form-group input:focus,
        .form-group select:focus {
            outline: none;
            border-color: #007bff;
        }

        .btn-group {
            display: flex;
            gap: 10px;
            margin-top: 20px;
        }

        .btn {
            flex: 1;
            padding: 10px 20px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-weight: bold;
            font-size: 14px;
            transition: all 0.3s ease;
        }

        .btn-update {
            background-color: #28a745;
            color: white;
        }

        .btn-update:hover {
            background-color: #218838;
        }

        .btn-cancel {
            background-color: #6c757d;
            color: white;
        }

        .btn-cancel:hover {
            background-color: #545b62;
        }

        /* Message */
        .message {
            padding: 15px;
            margin: 20px auto;
            max-width: 600px;
            border-radius: 5px;
            font-weight: bold;
        }

        .message.success {
            background-color: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }

        .message.error {
            background-color: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }

        /* Legend */
        .legend {
            margin: 20px auto;
            display: flex;
            justify-content: center;
            gap: 20px;
            flex-wrap: wrap;
        }

        .legend-item {
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .legend-box {
            width: 30px;
            height: 30px;
            border-radius: 5px;
        }

        /* Movie info header */
        .movie-info-header {
            background-color: white;
            padding: 15px;
            margin: 20px auto;
            max-width: 800px;
            border-radius: 10px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }

        .movie-info-header h3 {
            margin: 0;
            color: #007bff;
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

    <h2>Sơ đồ ghế phòng ${roomid}</h2>

    <!-- Hiển thị thông tin phim nếu có -->
    <c:if test="${not empty movieName}">
        <div class="movie-info-header">
            <h3>🎬 ${movieName}</h3>
        </div>
    </c:if>

    <!-- Nút quay lại -->
    <div class="back-navigation">
        <a href="SelectRoom.jsp" class="back-btn">
            <span class="arrow">←</span>
            Chọn phòng khác
        </a>
        <c:if test="${not empty movieid && movieid > 0}">
            <a href="movie?roomid=${roomid}" class="back-btn back-btn-primary">
                <span class="arrow">←</span>
                Chọn phim khác
            </a>
        </c:if>
    </div>

    <!-- Hiển thị thông báo -->
    <% if (success != null) { %>
        <div class="message success"><%= success %></div>
    <% } %>
    <% if (error != null) { %>
        <div class="message error"><%= error %></div>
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
        <div class="legend-item">
            <div class="legend-box broken"></div>
            <span>Hỏng</span>
        </div>
    </div>

    <div class="screen"></div>

    <!-- Khu vực ghế -->
    <div class="seat-area">
        <c:set var="count" value="0" />
        <div class="row">
            <c:forEach var="s" items="${listSeat}" varStatus="loop">
                <div 
                    class="seat ${s.booked eq 'Booked' ? 'booked' : (s.booked eq 'Broken' ? 'broken' : 'available')}"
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

    <!-- Container cho info và form -->
    <div class="main-container">
        <!-- Hộp thông tin -->
        <div class="info-box">
            <h3>Thông tin ghế</h3>
            <p><strong>Phòng:</strong> <span id="info-room">---</span></p>
            <p><strong>Ghế:</strong> <span id="info-seat">---</span></p>
            <p><strong>Giá:</strong> <span id="info-price">---</span></p>
            <p><strong>Trạng thái:</strong> <span id="info-status">---</span></p>
        </div>

        <!-- Form update -->
        <div class="update-form" id="updateForm">
            <h3>Cập nhật ghế</h3>
            <form id="seatUpdateForm" action="seat" method="post">
                <input type="hidden" name="action" value="update">
                <input type="hidden" name="roomid" id="update-roomid">
                <input type="hidden" name="seatid" id="update-seatid">
                <input type="hidden" name="movieid" value="${movieid}">
                <input type="hidden" name="showtimeid" value="${showtimeid}">

                <div class="form-group">
                    <label>Giá (VNĐ):</label>
                    <input type="number" name="price" id="update-price" required min="0" step="1000">
                </div>

                <div class="form-group">
                    <label>Trạng thái:</label>
                    <select name="status" id="update-status" required>
                        <option value="Available">Có thể đặt</option>
                        <option value="Broken">Hỏng</option>
                        <option value="Booked">Đã đặt</option>
                    </select>
                </div>

                <div class="btn-group">
                    <button type="button" class="btn btn-update" onclick="confirmUpdate()">
                        Cập nhật
                    </button>
                    <button type="button" class="btn btn-cancel" onclick="cancelUpdate()">
                        Hủy
                    </button>
                </div>
            </form>
        </div>
    </div>

</body>
</html>