<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no">
        <title>Đăng Ký Tài Khoản - Cinema</title>
        <link href="bootstrap.min.css" rel="stylesheet" type="text/css"/>
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
        
        <style>
            /* ===== OVERRIDE: Lavender Rose → Oxford Blue (Sử dụng palette thống nhất) ===== */
            :root{
                /* Ghi đè biến màu theo theme chính */
                --bg1:#FDABDD;   /* Lavender Rose */
                --bg2:#374A5A;   /* Oxford Blue  */
                --primary:#FDABDD; /* Màu nhấn chính */
                --secondary-light: #8b9eff; /* Màu phụ trợ sáng */
            }

            /* dùng selector mạnh hơn để thắng rule body cũ */
            html body{
                min-height:100vh;
                background: linear-gradient(135deg, var(--bg1), var(--bg2));
                color:#f8fafc; /* chữ sáng cho dễ đọc trên nền đậm */
            }

            /* (tùy chọn) phủ ánh sáng nhẹ cho nền lung linh hơn */
            @media (min-width:0){
                html body{
                    background:
                        radial-gradient(800px 400px at 20% 0%, rgba(253,171,221,0.25), transparent 60%),
                        radial-gradient(700px 350px at 80% 0%, rgba(55,74,90,0.20), transparent 60%),
                        linear-gradient(135deg, var(--bg1), var(--bg2));
                }
            }

            /* Điều chỉnh màu sắc cho Header và Links */
            .login-header h1 {
                color: var(--primary); /* Màu nhấn chính */
            }
            /* Đảm bảo liên kết 'Đăng nhập' ăn theo màu nhấn */
            .register-link a {
                color: var(--primary);
            }

            .register-link a:hover {
                color: #f8b2ce;
            }

            /* Điều chỉnh màu sắc cho nút REGISTER */
            .btn-login {
                background: linear-gradient(135deg, var(--primary) 0%, var(--bg2) 100%);
            }

            .btn-login:hover {
                background: linear-gradient(135deg, #f8b2ce 0%, #4a5d6e 100%);
            }
            
            /* Màu icon toggle password khi hover */
            .password-toggle:hover {
                color: var(--primary);
            }

            /* Dưới đây là các styles bạn đã cung cấp (giữ nguyên cấu trúc) */
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
            }

            body {
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                /* Đã được override bởi html body phía trên */
                min-height: 100vh;
                display: flex;
                justify-content: center;
                align-items: center;
                padding: 10px;
            }

            .login-container {
                background: rgba(40, 40, 43, 0.95);
                padding: 30px 25px; 
                border-radius: 24px;
                box-shadow: 0 20px 60px rgba(0, 0, 0, 0.4);
                width: 100%;
                max-width: 460px;
                backdrop-filter: blur(10px);
                animation: fadeIn 0.6s ease;
            }

            .login-header {
                text-align: center;
                margin-bottom: 25px;
            }

            .login-header h1 {
                /* Đã được override phía trên để dùng var(--primary) */
                font-size: 28px;
                margin-bottom: 8px;
                font-weight: 600;
                letter-spacing: 0.5px;
            }

            .login-header p {
                color: #b8b8b8;
                font-size: 14px;
                font-weight: 400;
            }

            .form-group {
                margin-bottom: 18px;
            }

            .form-group label {
                display: none;
            }
            
            .form-group input[type="text"],
            .form-group input[type="password"],
            .form-group input[type="email"],
            .form-group input[type="tel"] {
                width: 100%;
                padding: 14px 18px;
                background: rgba(60, 60, 65, 0.6);
                border: 2px solid rgba(139, 158, 255, 0.15); /* Giữ màu viền tím/xanh (secondary-light) */
                border-radius: 12px;
                color: #e0e0e0;
                font-size: 16px;
                transition: all 0.3s ease;
            }

            .form-group input:focus {
                outline: none;
                border-color: rgba(139, 158, 255, 0.5); /* Giữ màu viền tím/xanh (secondary-light) */
                background: rgba(60, 60, 65, 0.8);
                box-shadow: 0 0 0 3px rgba(139, 158, 255, 0.1); /* Giữ màu viền tím/xanh (secondary-light) */
            }

            .form-group input::placeholder {
                color: #888;
                font-size: 16px;
            }

            .password-wrapper {
                position: relative;
            }
            
            .password-toggle {
                position: absolute;
                right: 15px;
                top: 50%;
                transform: translateY(-50%);
                border: none;
                background: transparent;
                cursor: pointer;
                font-size: 20px;
                color: #888;
                padding: 5px;
                z-index: 10;
                transition: color 0.3s ease;
            }
            
            .password-toggle:hover {
                /* Đã được override phía trên để dùng var(--primary) */
                color: #8b9eff; /* Giữ lại màu secondary-light nếu cần 1 màu khác primary */
            }
            
            .btn-login {
                width: 100%;
                padding: 14px;
                /* Đã được override phía trên để dùng gradient mới */
                border: none;
                border-radius: 12px;
                color: white;
                font-size: 16px;
                font-weight: 600;
                cursor: pointer;
                transition: all 0.3s ease;
                text-transform: uppercase;
                letter-spacing: 1.5px;
                margin-top: 8px;
            }

            .btn-login:hover {
                transform: translateY(-2px);
                box-shadow: 0 8px 25px rgba(123, 140, 222, 0.35); /* Giữ lại màu shadow secondary-light */
                /* Đã được override phía trên */
            }

            .register-link {
                text-align: center;
                margin-top: 20px;
                color: #b8b8b8;
                font-size: 15px;
            }

            .register-link a {
                /* Đã được override phía trên để dùng var(--primary) */
                text-decoration: none;
                font-weight: 600;
                transition: color 0.3s ease;
            }

            @keyframes fadeIn {
                from { opacity: 0; transform: translateY(-30px); }
                to { opacity: 1; transform: translateY(0); }
            }

            /* Toast styles (Giữ nguyên cho sự nhất quán) */
            .toast-container {
                position: fixed;
                top: 20px;
                right: 20px;
                z-index: 1055;
                left: 20px;
                max-width: calc(100% - 40px);
            }

            .toast {
                background: rgba(40, 40, 43, 0.95);
                backdrop-filter: blur(10px);
                font-size: 14px;
            }

            .toast-danger {
                border: 1px solid rgba(220, 38, 38, 0.4);
                color: #fca5a5;
            }

            .toast-danger .toast-header {
                background: rgba(220, 38, 38, 0.15);
                color: #fca5a5;
                border-bottom: 1px solid rgba(220, 38, 38, 0.4);
            }

            .toast-danger .toast-body {
                color: #fca5a5;
                font-size: 14px;
            }

            .toast-success {
                border: 1px solid rgba(34, 197, 94, 0.4);
                color: #86efac;
            }

            .toast-success .toast-header {
                background: rgba(34, 197, 94, 0.15);
                color: #86efac;
                border-bottom: 1px solid rgba(34, 197, 94, 0.4);
            }

            .toast-success .toast-body {
                color: #86efac;
                font-size: 14px;
            }

            .toast-body {
                color: #e0e0e0;
                font-size: 14px;
            }

            /* Media query cho mobile (dưới 768px) */
            @media (max-width: 768px) {
                body {
                    padding: 5px;
                }

                .login-container {
                    padding: 20px 15px;
                    border-radius: 16px;
                    margin: 0 10px;
                }

                .login-header h1 {
                    font-size: 24px;
                }

                .login-header p {
                    font-size: 14px;
                }

                .form-group input[type="text"],
                .form-group input[type="password"],
                .form-group input[type="email"],
                .form-group input[type="tel"] {
                    font-size: 16px;
                    padding: 12px 16px;
                }

                .btn-login {
                    font-size: 16px;
                    padding: 12px;
                }

                .register-link {
                    font-size: 14px;
                }

                .toast-container {
                    right: 10px;
                    left: 10px;
                    top: 10px;
                }
            }

            /* Ngăn scroll ngang */
            html, body {
                overflow-x: hidden;
            }
        </style>
    </head>
    <body>
        <%
            // Flash message handling from session
            String error = (String) session.getAttribute("error");
            if (error != null) {
                session.removeAttribute("error");
                request.setAttribute("error", error);
            }
            String success = (String) session.getAttribute("success");
            if (success != null) {
                session.removeAttribute("success");
                request.setAttribute("success", success);
            }
        %>
        <div class="login-container">
            <div class="login-header">
                <h1>Register</h1>
                <p>Create your new account!</p>
            </div>
            
            <form method="post" action="register">
                
                <div class="form-group">
                    <label for="fullname">Full name</label>
                    <input type="text" name="fullname" id="fullname" required placeholder="Your Name" value="<%= request.getParameter("fullname") != null ? request.getParameter("fullname") : "" %>">
                </div>

                <div class="form-group">
                    <label for="phone">Contact Phone</label>
                    <input type="tel" name="phone" id="phone" required placeholder="Phone contact" value="<%= request.getParameter("phone") != null ? request.getParameter("phone") : "" %>">
                </div>
                
                <div class="form-group">
                    <label for="email">Email</label>
                    <input type="email" name="email" id="email" required placeholder="Email" value="<%= request.getParameter("email") != null ? request.getParameter("email") : "" %>">
                </div>

                <div class="form-group">
                    <label for="username">Username</label>
                    <input type="text" name="username" id="username" required placeholder="Username" value="<%= request.getParameter("username") != null ? request.getParameter("username") : "" %>">
                </div>

                <div class="form-group">
                    <label for="password">Password</label>
                    <div class="password-wrapper">
                        <input type="password" name="password" id="password" required placeholder="Password" value="<%= request.getParameter("password") != null ? request.getParameter("password") : "" %>">
                        <button type="button" class="password-toggle" id="togglePassword">
                            <i class="bi bi-eye-fill" id="eyeIcon"></i>
                        </button>
                    </div>
                </div>

                <button type="submit" class="btn-login">REGISTER</button>
            </form>

            <div class="register-link">
                Already have an account? <a href="login">Log in now!</a>
            </div>
        </div>

        <div class="toast-container">
            <% if(request.getAttribute("error") != null) { %>
                <div class="toast align-items-center text-white toast-danger border-0" role="alert" aria-live="assertive" aria-atomic="true" data-bs-autohide="false">
                    <div class="d-flex">
                        <div class="toast-body">
                            <%= request.getAttribute("error") %>
                        </div>
                        <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast" aria-label="Close"></button>
                    </div>
                </div>
            <% } %>
            <% if(request.getAttribute("success") != null) { %>
                <div class="toast align-items-center text-white toast-success border-0" role="alert" aria-live="assertive" aria-atomic="true" data-bs-autohide="true" data-bs-delay="5000">
                    <div class="d-flex">
                        <div class="toast-body">
                            <%= request.getAttribute("success") %>
                        </div>
                        <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast" aria-label="Close"></button>
                    </div>
                </div>
            <% } %>
        </div>

        <script src="bootstrap.bundle.min.js" type="text/javascript"></script>
        <script>
            // Script ẩn/hiện mật khẩu
            const togglePassword = document.getElementById('togglePassword');
            const passwordInput = document.getElementById('password'); 
            const eyeIcon = document.getElementById('eyeIcon');
            
            if (togglePassword && passwordInput) {
                togglePassword.addEventListener('click', function() {
                    const type = passwordInput.getAttribute('type') === 'password' ? 'text' : 'password';
                    passwordInput.setAttribute('type', type);
                    
                    if (type === 'text') {
                        eyeIcon.classList.remove('bi-eye-fill');
                        eyeIcon.classList.add('bi-eye-slash-fill');
                    } else {
                        eyeIcon.classList.remove('bi-eye-slash-fill');
                        eyeIcon.classList.add('bi-eye-fill');
                    }
                });
            }

            // Hiển thị toast nếu có error hoặc success
            document.addEventListener('DOMContentLoaded', function() {
                // Lấy tất cả các toast elements
                var toastElList = [].slice.call(document.querySelectorAll('.toast'));
                
                // Khởi tạo và hiển thị từng toast
                var toastList = toastElList.map(function(toastEl) {
                    var toast = new bootstrap.Toast(toastEl);
                    toast.show();
                    return toast;
                });
            });
        </script>
    </body>
</html>