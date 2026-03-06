<%-- 
    Document   : editProfile
    Created on : Oct 14, 2025, 8:26:51 AM
    Author     : Admin
--%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Update Personal Information</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css">

        <style>
            /* ===== THEME: Lavender Rose → Oxford Blue (từ home/login) ===== */
            :root {
                --bg1: #FDABDD;   /* Lavender Rose */
                --bg2: #374A5A;   /* Oxford Blue */
                --primary: #FDABDD;
            }

            html body {
                min-height: 100vh;
                background: 
                    radial-gradient(800px 400px at 20% 0%, rgba(253,171,221,0.25), transparent 60%),
                    radial-gradient(700px 350px at 80% 0%, rgba(55,74,90,0.20), transparent 60%),
                    linear-gradient(135deg, var(--bg1), var(--bg2));
                color: #f8fafc;
                padding: 0;
            }

            .container {
                max-width: 1280px;
            }

            /* ===== NAVBAR ===== */
            .navbar {
                background: linear-gradient(90deg, #374A5A, #FDABDD);
                border-bottom: 2px solid rgba(255,255,255,0.2);
            }
            .navbar-brand {
                color: #fff !important;
                text-shadow: 0 1px 6px rgba(0,0,0,.4);
                font-weight: 700;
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
            .navbar-nav .nav-link.active {
                color: #fff !important;
                border-bottom: 2px solid #FDABDD;
            }

            /* ===== AVATAR SECTION ===== */
            .avatar-section {
                text-align: center;
                margin-bottom: 2rem;
                animation: scaleIn 0.5s ease-out 0.2s backwards;
            }

            @keyframes scaleIn {
                from {
                    transform: scale(0.8);
                    opacity: 0;
                }
                to {
                    transform: scale(1);
                    opacity: 1;
                }
            }

            .avatar-circle {
                width: 120px;
                height: 120px;
                border-radius: 50%;
                background: linear-gradient(135deg, var(--primary), var(--bg2));
                display: inline-flex;
                align-items: center;
                justify-content: center;
                font-size: 3.5rem;
                color: white;
                box-shadow: 0 15px 35px rgba(0,0,0,0.3),
                    0 0 0 6px rgba(255,255,255,0.1);
                animation: float 3s ease-in-out infinite;
                position: relative;
                overflow: hidden;
                transition: all 0.3s ease;
            }

            .avatar-circle:hover {
                transform: translateY(-8px) scale(1.05);
                box-shadow: 0 20px 45px rgba(253,171,221,0.4),
                    0 0 0 8px rgba(255,255,255,0.15);
            }

            .avatar-circle i {
                filter: drop-shadow(0 4px 12px rgba(0, 0, 0, 0.3));
                transition: all 0.6s ease;
            }

            .avatar-circle:hover i {
                transform: scale(1.1) rotateY(360deg);
            }

            @keyframes float {
                0%, 100% {
                    transform: translateY(0px);
                }
                50% {
                    transform: translateY(-8px);
                }
            }

            .avatar-circle::before {
                content: '';
                position: absolute;
                top: 0;
                left: 0;
                right: 0;
                bottom: 0;
                background: linear-gradient(135deg, rgba(255,255,255,0.2), transparent);
                opacity: 0;
                transition: opacity 0.3s ease;
            }

            .avatar-circle:hover::before {
                opacity: 1;
            }

            /* ===== FORM CARD STYLE ===== */
            .profile-container {
                background: rgba(40, 40, 43, 0.95);
                padding: 40px;
                border-radius: 24px;
                box-shadow: 0 20px 60px rgba(0, 0, 0, 0.4);
                backdrop-filter: blur(10px);
                animation: fadeIn 0.6s ease;
                max-width: 650px;
                margin: 0 auto;
            }

            .page-title {
                text-align: center;
                margin-bottom: 30px;
                color: #FDABDD;
                font-size: 32px;
                font-weight: 700;
                letter-spacing: 0.5px;
                text-shadow: 0 2px 8px rgba(253, 171, 221, 0.3);
            }

            .form-group {
                margin-bottom: 20px;
            }

            .form-label {
                color: #e0e0e0;
                font-weight: 500;
                margin-bottom: 8px;
                display: flex;
                align-items: center;
                gap: 8px;
            }

            .form-label i {
                color: #FDABDD;
                font-size: 1.1rem;
            }

            /* ===== INPUT FIELDS WITH FOCUS ANIMATION ===== */
            .form-control {
                width: 100%;
                padding: 14px 18px;
                background: rgba(60, 60, 65, 0.5);
                border: 2px solid rgba(139, 158, 255, 0.15);
                border-radius: 12px;
                color: #a0a0a5;
                font-size: 16px;
                transition: all 0.3s ease;
            }

            .form-control:focus {
                outline: none;
                border-color: rgba(253, 171, 221, 0.6);
                background: rgba(255, 255, 255, 0.95);
                color: #1e293b;
                box-shadow: 0 0 0 4px rgba(253, 171, 221, 0.15);
                transform: translateY(-2px);
            }

            .form-control::placeholder {
                color: #888;
            }

            .form-control:disabled,
            .form-control:read-only {
                background: rgba(60, 60, 65, 0.3);
                cursor: not-allowed;
                color: #888;
            }

            /* ===== PASSWORD INPUT WRAPPER ===== */
            .password-wrapper {
                position: relative;
            }

            .password-toggle {
                position: absolute;
                right: 15px;
                top: 50%;
                transform: translateY(-50%);
                background: none;
                border: none;
                color: #a0a0a5;
                cursor: pointer;
                padding: 5px;
                font-size: 1.2rem;
                transition: all 0.3s ease;
                z-index: 10;
            }

            .password-toggle:hover {
                color: #FDABDD;
                transform: translateY(-50%) scale(1.15);
            }

            .password-wrapper .form-control {
                padding-right: 50px;
            }

            /* When input is focused, change icon color */
            .password-wrapper .form-control:focus ~ .password-toggle {
                color: #FDABDD;
            }

            /* ===== BUTTONS ===== */
            .btn-primary {
                background: linear-gradient(135deg, #FDABDD 0%, #374A5A 100%);
                border: none;
                border-radius: 12px;
                color: white;
                font-size: 16px;
                font-weight: 600;
                cursor: pointer;
                transition: all 0.3s ease;
                text-transform: uppercase;
                letter-spacing: 1.5px;
                padding: 14px 30px;
            }

            .btn-primary:hover {
                transform: translateY(-2px);
                box-shadow: 0 8px 25px rgba(253, 171, 221, 0.35);
                background: linear-gradient(135deg, #f8b2ce 0%, #4a5d6e 100%);
            }

            .btn-secondary {
                background: rgba(60, 60, 65, 0.6);
                border: 2px solid rgba(139, 158, 255, 0.15);
                color: #e0e0e0;
                padding: 14px 30px;
                border-radius: 12px;
                transition: all 0.3s ease;
                font-weight: 600;
                letter-spacing: 1px;
            }

            .btn-secondary:hover {
                background: rgba(60, 60, 65, 0.8);
                border-color: rgba(139, 158, 255, 0.5);
                color: #fff;
                transform: translateY(-2px);
            }

            @keyframes fadeIn {
                from { opacity: 0; transform: translateY(-30px); }
                to { opacity: 1; transform: translateY(0); }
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

            .toast-error {
                border: 1px solid rgba(220, 38, 38, 0.4);
                color: #fca5a5;
            }

            .toast-error .toast-header {
                background: rgba(220, 38, 38, 0.15);
                color: #fca5a5;
                border-bottom: 1px solid rgba(220, 38, 38, 0.4);
            }

            .toast-error .toast-body {
                color: #fca5a5;
                font-size: 14px;
            }

            .toast-body {
                color: #e0e0e0;
                font-size: 14px;
            }

            /* Mobile responsive */
            @media (max-width: 768px) {
                .profile-container {
                    padding: 25px 20px;
                    border-radius: 16px;
                    margin: 0 10px;
                }

                .page-title {
                    font-size: 26px;
                }

                .avatar-circle {
                    width: 100px;
                    height: 100px;
                    font-size: 3rem;
                }

                .btn-primary, .btn-secondary {
                    font-size: 14px;
                    padding: 12px 20px;
                }

                .toast-container {
                    right: 10px;
                    left: 10px;
                    top: 10px;
                }
            }
        </style>
    </head>
    <body>
        <!-- === NAVBAR === -->
        <nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow-sm mb-0">
            <div class="container">
                <a class="navbar-brand fw-bold" href="home">🎬 CinemaBooking</a>

                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarMain">
                    <span class="navbar-toggler-icon"></span>
                </button>

                <div class="collapse navbar-collapse" id="navbarMain">
                    <ul class="navbar-nav ms-auto">
                        <c:choose>
                            <c:when test="${not empty sessionScope.username}">
                                <li class="nav-item">
                                    <a class="nav-link" href="home">Home</a>
                                </li>
                                <li class="nav-item">
                                    <a class="nav-link active" href="edit">${sessionScope.username}</a>
                                </li>
                                <li class="nav-item">
                                    <a class="nav-link" href="logout">Logout</a>
                                </li>
                            </c:when>
                            <c:otherwise>
                                <li class="nav-item">
                                    <a class="nav-link" href="home">Home</a>
                                </li>
                                <li class="nav-item">
                                    <a class="nav-link" href="login">Login</a>
                                </li>
                                <li class="nav-item">
                                    <a class="nav-link" href="register">Register</a>
                                </li>
                            </c:otherwise>
                        </c:choose>
                    </ul>
                </div>
            </div>
        </nav>

        <div class="container py-4">
            <div class="profile-container">
                <!-- AVATAR SECTION -->
                <div class="avatar-section">
                    <div class="avatar-circle">
                        <i class="bi bi-person-fill-gear"></i>
                    </div>
                </div>

                <h1 class="page-title">Update Information</h1>
                
                <form action="edit" method="post">
                    <input type="hidden" name="action" value="update">
                    <input type="hidden" name="userId" value="${user.id}">
                    
                    <div class="mb-3">
                        <label for="username" class="form-label">
                            <i class="bi bi-person-badge"></i>
                            Username
                        </label>
                        <input type="text" class="form-control" id="username" name="username" value="${user.username}" readonly>
                    </div>
                    
                    <div class="mb-3">
                        <label for="fullname" class="form-label">
                            <i class="bi bi-person-lines-fill"></i>
                            Full Name
                        </label>
                        <input type="text" class="form-control" id="fullname" name="fullname" required value="${user.fullName}">
                    </div>
                    
                    <div class="mb-3">
                        <label for="email" class="form-label">
                            <i class="bi bi-envelope-at"></i>
                            Email
                        </label>
                        <input type="email" class="form-control" id="email" name="email" required value="${user.email}">
                    </div>
                    
                    <div class="mb-3">
                        <label for="phone" class="form-label">
                            <i class="bi bi-phone"></i>
                            Phone Contact
                        </label>
                        <input type="tel" class="form-control" id="phone" name="phone" required value="${user.phone}">
                    </div>
                    
                    <div class="mb-3">
                        <label for="currentPassword" class="form-label">
                            <i class="bi bi-shield-lock"></i>
                            Current Password (Required to Change Password)
                        </label>
                        <div class="password-wrapper">
                            <input type="password" class="form-control" id="currentPassword" name="currentPassword" placeholder="Current Password">
                            <button type="button" class="password-toggle" onclick="togglePassword('currentPassword')">
                                <i class="bi bi-eye" id="currentPassword-icon"></i>
                            </button>
                        </div>
                    </div>
                    
                    <div class="mb-3">
                        <label for="newPassword" class="form-label">
                            <i class="bi bi-key"></i>
                            New Password (Leave blank if you do not want to change)
                        </label>
                        <div class="password-wrapper">
                            <input type="password" class="form-control" id="newPassword" name="newPassword" placeholder="New Password">
                            <button type="button" class="password-toggle" onclick="togglePassword('newPassword')">
                                <i class="bi bi-eye" id="newPassword-icon"></i>
                            </button>
                        </div>
                    </div>
                    
                    <div class="d-flex gap-2 mt-4">
                        <button type="submit" class="btn btn-primary flex-fill">
                            <i class="bi bi-check-circle me-2"></i>Update
                        </button>
                        <a href="profile" class="btn btn-secondary flex-fill">
                            <i class="bi bi-x-circle me-2"></i>Cancel
                        </a>
                    </div>
                </form>
            </div>
        </div>

        <!-- Toast container for success/error alerts -->
        <div class="toast-container">
            <% 
                String success = (String) session.getAttribute("success");
                if (success != null) {
                    session.removeAttribute("success");
            %>
                <div class="toast align-items-center text-white toast-success border-0" role="alert" aria-live="assertive" aria-atomic="true" data-bs-autohide="true" data-bs-delay="5000">
                    <div class="d-flex">
                        <div class="toast-body">
                            <%= success %>
                        </div>
                        <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast" aria-label="Close"></button>
                    </div>
                </div>
            <% } %>
            
            <% 
                String error = (String) session.getAttribute("error");
                if (error != null) {
                    session.removeAttribute("error");
            %>
                <div class="toast align-items-center text-white toast-error border-0" role="alert" aria-live="assertive" aria-atomic="true" data-bs-autohide="false">
                    <div class="d-flex">
                        <div class="toast-body">
                            <%= error %>
                        </div>
                        <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast" aria-label="Close"></button>
                    </div>
                </div>
            <% } %>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
        <script>
            // Toast initialization
            document.addEventListener('DOMContentLoaded', function() {
                const successToastEl = document.querySelector('.toast-success');
                if (successToastEl) {
                    const successToast = new bootstrap.Toast(successToastEl);
                    successToast.show();
                }
                const errorToastEl = document.querySelector('.toast-error');
                if (errorToastEl) {
                    const errorToast = new bootstrap.Toast(errorToastEl);
                    errorToast.show();
                }
            });

            // Password toggle function
            function togglePassword(inputId) {
                const input = document.getElementById(inputId);
                const icon = document.getElementById(inputId + '-icon');
                
                if (input.type === 'password') {
                    input.type = 'text';
                    icon.classList.remove('bi-eye');
                    icon.classList.add('bi-eye-slash');
                } else {
                    input.type = 'password';
                    icon.classList.remove('bi-eye-slash');
                    icon.classList.add('bi-eye');
                }
            }
        </script>
    </body>
</html>