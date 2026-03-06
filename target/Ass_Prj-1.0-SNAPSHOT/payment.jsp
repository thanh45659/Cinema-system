<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no">
        <title>Payment - Cinema Booking</title>       
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
        <style>
            /* ===== THEME: Lavender Rose → Oxford Blue ===== */
            :root {
                --bg1: #FDABDD;
                --bg2: #374A5A;
                --primary: #FDABDD;
            }

            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
            }

            html body {
                min-height: 100vh;
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                background:
                    radial-gradient(800px 400px at 20% 0%, rgba(253,171,221,0.25), transparent 60%),
                    radial-gradient(700px 350px at 80% 0%, rgba(55,74,90,0.20), transparent 60%),
                    linear-gradient(135deg, var(--bg1), var(--bg2));
                color: #f8fafc;
                display: flex;
                justify-content: center;
                align-items: center;
                padding: 20px;
                overflow-x: hidden;
            }

            .payment-container {
                background: rgba(40, 40, 43, 0.95);
                padding: 35px 30px;
                border-radius: 24px;
                box-shadow: 0 20px 60px rgba(0, 0, 0, 0.4);
                width: 100%;
                max-width: 480px;
                backdrop-filter: blur(10px);
                animation: fadeInUp 0.6s ease;
            }

            @keyframes fadeInUp {
                from {
                    opacity: 0;
                    transform: translateY(30px);
                }
                to {
                    opacity: 1;
                    transform: translateY(0);
                }
            }

            .payment-header {
                text-align: center;
                margin-bottom: 30px;
            }

            .payment-header h1 {
                color: var(--primary);
                font-size: 32px;
                margin-bottom: 8px;
                font-weight: 700;
                letter-spacing: 0.5px;
                background: linear-gradient(135deg, #FDABDD, #ff8cc8);
                -webkit-background-clip: text;
                -webkit-text-fill-color: transparent;
            }

            .payment-header p {
                color: #b8b8b8;
                font-size: 15px;
                font-weight: 400;
            }

            .qr-section {
                text-align: center;
                margin-bottom: 25px;
                animation: scaleIn 0.5s ease 0.2s backwards;
            }

            @keyframes scaleIn {
                from {
                    transform: scale(0.85);
                    opacity: 0;
                }
                to {
                    transform: scale(1);
                    opacity: 1;
                }
            }

            .qr-wrapper {
                background: white;
                padding: 15px;
                border-radius: 16px;
                display: inline-block;
                box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
                margin-bottom: 15px;
            }

            .qr-wrapper img {
                width: 220px;
                height: 220px;
                display: block;
                border-radius: 8px;
                object-fit: contain;
            }

            .qr-label {
                color: #e0e0e0;
                font-size: 14px;
                font-weight: 500;
                margin-top: 10px;
            }

            .balance-info {
                background: linear-gradient(135deg, rgba(34, 197, 94, 0.1), rgba(34, 197, 94, 0.05));
                border-left: 4px solid #22c55e;
                padding: 12px 15px;
                border-radius: 12px;
                margin-bottom: 15px;
                display: flex;
                justify-content: space-between;
                align-items: center;
            }

            .balance-info p {
                margin: 0;
                color: #86efac;
                font-size: 14px;
            }

            .balance-info strong {
                color: #22c55e;
                font-size: 16px;
            }

            .amount-required {
                background: linear-gradient(135deg, rgba(253,171,221,0.15), rgba(253,171,221,0.05));
                border-left: 4px solid var(--primary);
                padding: 12px 15px;
                border-radius: 12px;
                margin-bottom: 15px;
                display: flex;
                justify-content: space-between;
                align-items: center;
            }

            .amount-required p {
                margin: 0;
                color: #f1c1e6;
                font-size: 14px;
            }

            .amount-required strong {
                color: var(--primary);
                font-size: 18px;
                font-weight: 700;
            }

            .form-group {
                margin-bottom: 20px;
                animation: fadeInLeft 0.5s ease 0.3s backwards;
            }

            @keyframes fadeInLeft {
                from {
                    transform: translateX(-20px);
                    opacity: 0;
                }
                to {
                    transform: translateX(0);
                    opacity: 1;
                }
            }

            .form-group label {
                display: block;
                color: #e0e0e0;
                font-size: 14px;
                font-weight: 600;
                margin-bottom: 8px;
                text-transform: uppercase;
                letter-spacing: 0.5px;
            }

            .form-group input[type="number"],
            .form-group input[type="text"] {
                width: 100%;
                padding: 14px 18px;
                background: rgba(60, 60, 65, 0.6);
                border: 2px solid rgba(253, 171, 221, 0.15);
                border-radius: 12px;
                color: #e0e0e0;
                font-size: 16px;
                transition: all 0.3s ease;
            }

            .form-group input:focus {
                outline: none;
                border-color: rgba(253, 171, 221, 0.5);
                background: rgba(60, 60, 65, 0.8);
                box-shadow: 0 0 0 3px rgba(253, 171, 221, 0.1);
            }

            .form-group input::placeholder {
                color: #888;
            }

            .info-box {
                background: linear-gradient(135deg, rgba(253,171,221,0.1), rgba(55,74,90,0.1));
                border-left: 4px solid var(--primary);
                padding: 15px;
                border-radius: 12px;
                margin-bottom: 20px;
                animation: fadeIn 0.5s ease 0.4s backwards;
            }

            @keyframes fadeIn {
                from { opacity: 0; }
                to { opacity: 1; }
            }

            .info-box p {
                margin: 0;
                color: #d0d0d0;
                font-size: 14px;
                line-height: 1.6;
            }

            .info-box strong {
                color: var(--primary);
            }

            .btn-payment {
                width: 100%;
                padding: 14px;
                background: linear-gradient(135deg, var(--primary) 0%, #ff8cc8 100%);
                border: none;
                border-radius: 12px;
                color: white;
                font-size: 16px;
                font-weight: 600;
                cursor: pointer;
                transition: all 0.3s ease;
                text-transform: uppercase;
                letter-spacing: 1.5px;
                margin-bottom: 12px;
                animation: fadeInUp 0.5s ease 0.5s backwards;
            }

            .btn-payment:hover {
                transform: translateY(-2px);
                box-shadow: 0 8px 25px rgba(253, 171, 221, 0.4);
                background: linear-gradient(135deg, #ff8cc8 0%, #FDABDD 100%);
            }

            .btn-payment:active {
                transform: translateY(0);
            }

            .btn-payment i {
                margin-right: 8px;
            }

            .btn-back {
                width: 100%;
                padding: 12px;
                background: linear-gradient(135deg, var(--bg2), #2d3e4e);
                border: none;
                border-radius: 12px;
                color: white;
                font-size: 15px;
                font-weight: 600;
                cursor: pointer;
                transition: all 0.3s ease;
                text-decoration: none;
                display: inline-block;
                text-align: center;
                animation: fadeInUp 0.5s ease 0.6s backwards;
            }

            .btn-back:hover {
                transform: translateY(-2px);
                box-shadow: 0 8px 25px rgba(55, 74, 90, 0.4);
                color: white;
                text-decoration: none;
            }

            .btn-back i {
                margin-right: 6px;
            }

            @media (max-width: 768px) {
                body {
                    padding: 10px;
                }

                .payment-container {
                    padding: 25px 20px;
                }

                .payment-header h1 {
                    font-size: 26px;
                }

                .qr-wrapper img {
                    width: 180px;
                    height: 180px;
                }
            }
        </style>
    </head>
    <body>
        <div class="payment-container">
            <div class="payment-header">
                <h1><i class="bi bi-credit-card-2-front"></i> Payment</h1>
                <p>Scan QR code to complete payment</p>
            </div>

            <div class="qr-section">
                <div class="qr-wrapper">
                    <!-- Luôn dùng ảnh QR tĩnh -->
                    <img src="${pageContext.request.contextPath}/qrstk.jpg" alt="QR Code Payment" onerror="this.src='data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 width=%22220%22 height=%22220%22%3E%3Crect fill=%22%23ddd%22 width=%22220%22 height=%22220%22/%3E%3Ctext x=%2250%25%22 y=%2250%25%22 text-anchor=%22middle%22 dy=%22.3em%22 fill=%22%23999%22%3EQR Code%3C/text%3E%3C/svg%3E';">
                </div>
                
                <c:if test="${not empty sessionScope.uniqueCode}">
                    <p class="qr-label">
                        <i class="bi bi-qr-code"></i> Scan with Banking App
                        <br>
                        <span style="color: var(--primary); font-weight: bold; font-size: 16px;">
                            Nội dung: ${sessionScope.uniqueCode}
                        </span>
                    </p>
                </c:if>
                
                <c:if test="${empty sessionScope.uniqueCode}">
                    <p class="qr-label">
                        <i class="bi bi-qr-code"></i> Quét mã QR để thanh toán
                    </p>
                </c:if>
            </div>

            <!-- Hiển thị số dư hiện tại -->
            <c:if test="${not empty sessionScope.user and sessionScope.user.balance != null}">
                <div class="balance-info">
                    <p><i class="bi bi-wallet2"></i> Số dư hiện tại:</p>
                    <strong>${String.format("%,.0f", sessionScope.user.balance)} VNĐ</strong>
                </div>
            </c:if>

            <!-- Hiển thị số tiền cần chuyển -->
            <c:if test="${not empty sessionScope.totalAmount}">
                <div class="amount-required">
                    <p><i class="bi bi-cash-coin"></i> Số tiền cần chuyển:</p>
                    <strong>${String.format("%,.0f", sessionScope.totalAmount)} VNĐ</strong>
                </div>
            </c:if>

            <form method="post" action="payment" id="paymentForm">
                <div class="form-group">
                    <label for="amount">
                        <i class="bi bi-cash-stack"></i> Số tiền đã chuyển (VND)
                    </label>
                    <input type="text" 
                           name="amount" 
                           id="amount" 
                           required 
                           placeholder="Nhập số tiền bạn đã chuyển khoản"
                           value="">
                    <small style="color: #fca5a5; display: block; margin-top: 5px;">
                        <i class="bi bi-exclamation-triangle"></i> Vui lòng nhập chính xác số tiền bạn đã chuyển
                    </small>
                </div>

                <div class="form-group">
                    <label for="description">
                        <i class="bi bi-chat-left-text"></i> Ghi chú (Tùy chọn)
                    </label>
                    <input type="text" 
                           name="description" 
                           id="description" 
                           placeholder="Ghi chú thanh toán" 
                           value="${sessionScope.movieName != null ? sessionScope.movieName : ''}">
                </div>

                <div class="info-box">
                    <p><strong><i class="bi bi-info-circle"></i> Hướng dẫn thanh toán:</strong></p>
                    <p>1. Mở ứng dụng ngân hàng của bạn</p>
                    <p>2. Quét mã QR code phía trên</p>
                    <p>3. Chuyển khoản với số tiền cần thanh toán</p>
                    <p>4. Nhập số tiền đã chuyển vào form bên dưới</p>
                    <p>5. Nhấn "Xác nhận thanh toán"</p>
                    <p style="color: #86efac; margin-top: 8px;">
                        <i class="bi bi-check-circle"></i> Chuyển dư? Tiền dư sẽ được cộng vào ví của bạn
                    </p>
                    <p style="color: #fca5a5; margin-top: 5px;">
                        <i class="bi bi-x-circle"></i> Chuyển thiếu? Giao dịch sẽ bị từ chối
                    </p>
                </div>

                <button type="submit" class="btn-payment">
                    <i class="bi bi-check-circle-fill"></i>
                    Xác nhận thanh toán
                </button>
            </form>

            <a href="historybooking" class="btn-back">
                <i class="bi bi-arrow-left-circle"></i>
                Về lịch sử đặt vé
            </a>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
        
        <script>
            // CHỈ HIỂN thị thông báo LỖI, KHÔNG hiển thị thông báo thành công ở trang payment
            <c:if test="${not empty requestScope.error}">
                Swal.fire({
                    icon: 'error',
                    title: 'Lỗi thanh toán!',
                    text: '${requestScope.error}',
                    confirmButtonColor: '#FDABDD',
                    background: 'rgba(40, 40, 43, 0.95)',
                    color: '#f8fafc'
                });
            </c:if>

            // Format number input with thousand separators
            const amountInput = document.getElementById('amount');
            
            amountInput.addEventListener('blur', function() {
                if (this.value) {
                    let cleanValue = this.value.replace(/,/g, '');
                    let numValue = parseFloat(cleanValue);
                    if (!isNaN(numValue) && numValue > 0) {
                        this.value = numValue.toLocaleString('en-US');
                    }
                }
            });

            amountInput.addEventListener('focus', function() {
                if (this.value) {
                    this.value = this.value.replace(/,/g, '');
                }
            });

            document.getElementById('paymentForm').addEventListener('submit', function(e) {
                // Xóa dấu phẩy trước khi submit
                if (amountInput.value) {
                    amountInput.value = amountInput.value.replace(/,/g, '');
                }
                
                // Validate số tiền đã nhập
                if (!amountInput.value || amountInput.value.trim() === '') {
                    e.preventDefault();
                    Swal.fire({
                        icon: 'warning',
                        title: 'Thiếu thông tin!',
                        text: 'Vui lòng nhập số tiền bạn đã chuyển khoản',
                        confirmButtonColor: '#FDABDD',
                        background: 'rgba(40, 40, 43, 0.95)',
                        color: '#f8fafc'
                    });
                    return false;
                }
                
                let amount = parseFloat(amountInput.value);
                if (isNaN(amount) || amount <= 0) {
                    e.preventDefault();
                    Swal.fire({
                        icon: 'warning',
                        title: 'Số tiền không hợp lệ!',
                        text: 'Vui lòng nhập số tiền hợp lệ (lớn hơn 0)',
                        confirmButtonColor: '#FDABDD',
                        background: 'rgba(40, 40, 43, 0.95)',
                        color: '#f8fafc'
                    });
                    return false;
                }
            });
        </script>
    </body>
</html>