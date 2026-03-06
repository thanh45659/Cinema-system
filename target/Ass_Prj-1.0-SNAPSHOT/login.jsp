<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no">
        <title>Login - Cinema</title>
        
        <link href="bootstrap.min.css" rel="stylesheet" type="text/css"/>
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
        <style>
            /* ===== OVERRIDE: Lavender Rose → Oxford Blue (không đụng code cũ) ===== */
            :root{
                /* ghi đè biến để nút/viền ăn theo palette mới */
                --bg1:#FDABDD;   /* Lavender Rose */
                --bg2:#374A5A;   /* Oxford Blue  */
                --primary:#FDABDD;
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

            /* CSS Chính (Đảm bảo các styles cũ vẫn hoạt động) */
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
            }

            body {
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                /* Giữ nguyên gradient từ CSS bạn gửi */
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
                /* Đảm bảo màu sắc theo theme */
                color: var(--primary); 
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
            .form-group input[type="password"] {
                width: 100%;
                padding: 14px 18px;
                background: rgba(60, 60, 65, 0.6);
                border: 2px solid rgba(139, 158, 255, 0.15);
                border-radius: 12px;
                color: #e0e0e0;
                font-size: 16px; 
                transition: all 0.3s ease;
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
            
            #u_pwd {
                padding-right: 50px;
            }

            .btn-login {
                width: 100%;
                padding: 14px;
                background: linear-gradient(135deg, var(--bg2) 0%, var(--primary) 100%);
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
                box-shadow: 0 8px 25px rgba(0, 0, 0, 0.3);
                background: linear-gradient(135deg, #4a5d6e 0%, #ff8cc8 100%);
            }

            .register-link {
                text-align: center;
                margin-top: 20px; 
                color: #b8b8b8;
                font-size: 15px;
            }

            .register-link a {
                color: var(--primary);
                text-decoration: none;
                font-weight: 600;
                transition: color 0.3s ease;
            }
            
            /* Toast styles */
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

            .toast-danger .toast-body {
                color: #fca5a5;
            }

            .toast-success {
                border: 1px solid rgba(34, 197, 94, 0.4);
                color: #86efac;
            }

            .toast-success .toast-body {
                color: #86efac;
            }
        </style>
    </head>
    <body>
        
        <%-- Logic xử lý Flash Message từ Session và chuyển sang Request --%>
        <% 
            // 1. Xử lý lỗi từ Session (Dùng cho Register -> Login, hoặc Redirect)
            String sessionError = (String) session.getAttribute("error");
            if (sessionError != null) {
                session.removeAttribute("error");
                // Chuyển sang request scope để Toast hiển thị
                request.setAttribute("error", sessionError); 
            }
            
            // 2. Xử lý thành công từ Session (Dùng cho Register -> Login)
            String sessionSuccess = (String) session.getAttribute("success");
            if (sessionSuccess != null) {
                session.removeAttribute("success");
                // Chuyển sang request scope để Toast hiển thị
                request.setAttribute("success", sessionSuccess); 
            }
            
            // 3. Lấy lại username đã nhập từ Request (Nếu POST thất bại dùng forward)
            String oldUsername = (String) request.getAttribute("username");
            if (oldUsername == null) {
                // Nếu không có trong Request, kiểm tra Query Parameter (ít dùng)
                oldUsername = request.getParameter("user"); 
            }
            if (oldUsername == null) {
                oldUsername = "";
            }
        %>
        
        <div class="login-container">
            <div class="login-header">
                <h1>Login</h1>
                <p>Welcome! Log in to continue.</p>
            </div>

            <form method="post" action="login">
                <div class="form-group">
                    <label for="u_id">Username</label>
                    <%-- Giữ lại giá trị username khi submit thất bại --%>
                    <input type="text" name="user" id="u_id" required placeholder="Username" value="<%= oldUsername %>">
                </div>

                <div class="form-group">
                    <label for="u_pwd">Password</label>
                    <div class="password-wrapper">
                        <input type="password" name="pass" id="u_pwd" required placeholder="Password">
                        <button type="button" class="password-toggle" id="togglePassword">
                            <i class="bi bi-eye-fill" id="eyeIcon"></i>
                        </button>
                    </div>
                </div>

                <button type="submit" class="btn-login">Login</button>
            </form>

            <div class="register-link">
                Don't have account? <a href="register">Register!</a>
            </div>
        </div>

        <div class="toast-container">
            
            <%-- Hiển thị LỖI (error) --%>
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
            
            <%-- Hiển thị THÀNH CÔNG (success) --%>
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
            // === JAVASCRIPT CHO TOGGLE PASSWORD ===
            const togglePassword = document.getElementById('togglePassword');
            const passwordInput = document.getElementById('u_pwd');
            const eyeIcon = document.getElementById('eyeIcon');
            
            togglePassword.addEventListener('click', function() {
                const currentType = passwordInput.getAttribute('type') === 'password' ? 'text' : 'password';
                passwordInput.setAttribute('type', currentType);
                
                if (currentType === 'text') {
                    eyeIcon.classList.remove('bi-eye-fill');
                    eyeIcon.classList.add('bi-eye-slash-fill');
                } else {
                    eyeIcon.classList.remove('bi-eye-slash-fill');
                    eyeIcon.classList.add('bi-eye-fill');
                }
            });
            
            // === JAVASCRIPT KHỞI TẠO TOASTS ===
            document.addEventListener('DOMContentLoaded', function () {
                var toastElList = [].slice.call(document.querySelectorAll('.toast'))
                var toastList = toastElList.map(function (toastEl) {
                    var toast = new bootstrap.Toast(toastEl, {}); // Khởi tạo toast
                    toast.show(); // Hiển thị toast
                    return toast;
                })
            });

        </script>
    </body>
</html>