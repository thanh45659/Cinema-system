<%-- 
    Document   : profile
    Created on : Oct 30, 2025, 12:01:36 AM
    Author     : ASUS
--%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %> 
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>User Profile | Cinema Booking</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css">
        <style>
            /* ===== THEME ===== */
            :root {
                --bg1: #FDABDD;    /* Lavender Rose */
                --bg2: #374A5A;    /* Oxford Blue  */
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
                padding: 0; 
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

            /* ===== PROFILE CONTAINER ===== */
            .profile-container {
                max-width: 900px;
                margin: 0 auto;
                animation: fadeInUp 0.6s ease-out;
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

            /* ===== HEADER ===== */
            .profile-header {
                text-align: center;
                margin-bottom: 2.5rem;
                animation: fadeIn 0.8s ease-out;
            }

            @keyframes fadeIn {
                from { opacity: 0; }
                to { opacity: 1; }
            }

            .profile-title {
                font-size: 3rem;
                font-weight: 900;
                background: linear-gradient(90deg, #fff, #ffe0f0, #ffd3ec, #fff);
                -webkit-background-clip: text;
                -webkit-text-fill-color: transparent;
                text-shadow: -1px -1px 1px rgba(255,255,255,.85),
                    1px 1px 3px rgba(180,120,160,.35),
                    0 0 10px rgba(255,200,230,.22);
                margin-bottom: 0.5rem;
                animation: glow 2s ease-in-out infinite alternate;
            }

            @keyframes glow {
                from {
                    filter: drop-shadow(0 0 10px rgba(253,171,221,0.3));
                }
                to {
                    filter: drop-shadow(0 0 20px rgba(253,171,221,0.6));
                }
            }

            /* ===== AVATAR SECTION ===== */
            .avatar-section {
                text-align: center;
                margin-bottom: 2.5rem;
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
                width: 180px;
                height: 180px;
                border-radius: 50%;
                background: linear-gradient(135deg, var(--primary), var(--bg2));
                display: inline-flex;
                align-items: center;
                justify-content: center;
                font-size: 5rem;
                color: white;
                box-shadow: 0 15px 35px rgba(0,0,0,0.3),
                    0 0 0 8px rgba(255,255,255,0.1);
                animation: float 3s ease-in-out infinite;
                position: relative;
                overflow: hidden;
                transition: all 0.3s ease;
            }

            .avatar-circle:hover {
                transform: translateY(-10px) scale(1.05);
                box-shadow: 0 20px 45px rgba(253,171,221,0.4),
                    0 0 0 10px rgba(255,255,255,0.15);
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
                    transform: translateY(-10px);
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

            /* ===== INFO CARD ===== */
            .info-card {
                background: var(--card-bg);
                border-radius: 20px;
                padding: 2rem;
                box-shadow: 0 20px 40px rgba(0,0,0,0.2);
                backdrop-filter: blur(10px);
                animation: slideIn 0.6s ease-out 0.3s backwards;
            }
            
            @keyframes slideIn {
                from {
                    transform: translateX(-30px);
                    opacity: 0;
                }
                to {
                    transform: translateX(0);
                    opacity: 1;
                }
            }

            /* ===== INFO GRID ===== */
            .info-grid {
                display: grid;
                grid-template-columns: repeat(2, 1fr);
                gap: 1.5rem;
                margin-bottom: 1rem;
            }

            /* ===== INFO ROW ===== */
            .info-row {
                display: flex;
                align-items: center;
                padding: 1.2rem;
                border-radius: 12px;
                background: linear-gradient(135deg, rgba(253,171,221,0.08), rgba(55,74,90,0.08));
                border-left: 4px solid var(--primary);
                transition: all 0.3s ease;
                animation: fadeInLeft 0.5s ease-out backwards;
            }

            .info-row:nth-child(1) { animation-delay: 0.4s; }
            .info-row:nth-child(2) { animation-delay: 0.5s; }
            .info-row:nth-child(3) { animation-delay: 0.6s; }
            .info-row:nth-child(4) { animation-delay: 0.7s; }
            .info-row:nth-child(5) { animation-delay: 0.8s; }
            .info-row:nth-child(6) { animation-delay: 0.9s; }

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

            .info-row:hover {
                transform: translateX(5px);
                box-shadow: 0 8px 16px rgba(0,0,0,0.15);
                background: linear-gradient(135deg, rgba(253,171,221,0.15), rgba(55,74,90,0.15));
            }

            .info-icon {
                width: 50px;
                height: 50px;
                border-radius: 12px;
                background: linear-gradient(135deg, var(--primary), #ff8cc8);
                display: flex;
                align-items: center;
                justify-content: center;
                margin-right: 1.2rem;
                box-shadow: 0 4px 12px rgba(253,171,221,0.4);
            }

            .info-icon i {
                font-size: 1.3rem;
                color: white;
            }

            .info-content {
                flex: 1;
            }

            .info-label {
                font-size: 0.85rem;
                font-weight: 600;
                color: #64748b;
                text-transform: uppercase;
                letter-spacing: 0.5px;
                margin-bottom: 0.25rem;
            }

            .info-value {
                font-size: 1.1rem;
                font-weight: 600;
                color: #1e293b;
            }

            /* ===== BALANCE HIGHLIGHT ===== */
            .balance-row {
                background: linear-gradient(135deg, rgba(34,197,94,0.1), rgba(16,185,129,0.1));
                border-left-color: #10b981;
                grid-column: 1 / -1;
            }

            .balance-row .info-icon {
                background: linear-gradient(135deg, #10b981, #059669);
            }

            .balance-row .info-value {
                color: #059669;
                font-size: 1.4rem;
                font-weight: 700;
            }

            /* ===== ACTION BUTTONS ===== */
            .action-buttons {
                display: flex;
                gap: 1rem;
                margin-top: 2rem;
                animation: fadeInUp 0.6s ease-out 1.2s backwards;
            }

            .btn-action {
                flex: 1;
                padding: 0.9rem 1.5rem;
                border-radius: 12px;
                font-weight: 600;
                border: none;
                cursor: pointer;
                transition: all 0.3s ease;
                text-decoration: none;
                display: inline-flex;
                align-items: center;
                justify-content: center;
                gap: 0.5rem;
            }

            .btn-edit {
                background: linear-gradient(135deg, var(--primary), #ff8cc8);
                color: white;
                box-shadow: 0 4px 12px rgba(253,171,221,0.4);
            }

            .btn-edit:hover {
                transform: translateY(-2px);
                box-shadow: 0 8px 20px rgba(253,171,221,0.5);
                color: white;
            }
            
            .btn-history {
                background: linear-gradient(135deg, #3b82f6, #2563eb);
                color: white;
                box-shadow: 0 4px 12px rgba(59,130,246,0.4);
            }

            .btn-history:hover {
                transform: translateY(-2px);
                box-shadow: 0 8px 20px rgba(59,130,246,0.5);
                color: white;
            }

            .btn-back {
                background: linear-gradient(135deg, var(--bg2), #2d3e4e);
                color: white;
                box-shadow: 0 4px 12px rgba(55,74,90,0.4);
            }

            .btn-back:hover {
                transform: translateY(-2px);
                box-shadow: 0 8px 20px rgba(55,74,90,0.5);
                color: white;
            }

            /* ===== RESPONSIVE ===== */
            @media (max-width: 768px) {
                .profile-title {
                    font-size: 2rem;
                }

                .avatar-circle {
                    width: 150px;
                    height: 150px;
                    font-size: 4rem;
                }

                .info-card {
                    padding: 1.5rem;
                }

                .info-grid {
                    grid-template-columns: 1fr;
                    gap: 1rem;
                }

                .info-row {
                    padding: 1rem;
                }

                .action-buttons {
                    flex-direction: column;
                }
            }
        </style>
    </head>
    <body>
        <nav class="navbar navbar-expand-lg navbar-dark mb-0">
            <div class="container">
                <a class="navbar-brand" href="home">🎬 CinemaBooking</a>
            </div>
        </nav>

        <div class="container-fluid bg-transparent p-2">
            <div class="container">
                <c:if test="${not empty sessionScope.success}">
                    <div class="alert alert-success alert-dismissible fade show my-1 py-2" role="alert">
                        ${sessionScope.success}
                        <button type="button" class="btn-close p-1" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
                    <% session.removeAttribute("success"); %>
                </c:if>
                <c:if test="${not empty sessionScope.error}">
                    <div class="alert alert-danger alert-dismissible fade show my-1 py-2" role="alert">
                        ${sessionScope.error}
                        <button type="button" class="btn-close p-1" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
                    <% session.removeAttribute("error"); %>
                </c:if>
            </div>
        </div>

        <div class="container py-4">
            <div class="profile-container">
                <div class="profile-header">
                    <h1 class="profile-title">User Profile</h1>
                </div>

                <!-- AVATAR SECTION -->
                <div class="avatar-section">
                    <div class="avatar-circle">
                        <i class="bi bi-person-fill"></i>
                    </div>
                </div>

                <div class="info-card">
                    <div class="info-grid">
                        <div class="info-row">
                            <div class="info-icon">
                                <i class="bi bi-person-badge"></i>
                            </div>
                            <div class="info-content">
                                <div class="info-label">Username</div>
                                <div class="info-value">${user.username}</div>
                            </div>
                        </div>

                        <div class="info-row">
                            <div class="info-icon">
                                <i class="bi bi-person-lines-fill"></i>
                            </div>
                            <div class="info-content">
                                <div class="info-label">Full Name</div>
                                <div class="info-value">${user.fullName}</div>
                            </div>
                        </div>

                        <div class="info-row">
                            <div class="info-icon">
                                <i class="bi bi-envelope-at"></i>
                            </div>
                            <div class="info-content">
                                <div class="info-label">Email</div>
                                <div class="info-value">${user.email}</div>
                            </div>
                        </div>

                        <div class="info-row">
                            <div class="info-icon">
                                <i class="bi bi-award"></i>
                            </div>
                            <div class="info-content">
                                <div class="info-label">Role</div>
                                <div class="info-value">${user.role}</div>
                            </div>
                        </div>

                        <div class="info-row">
                            <div class="info-icon">
                                <i class="bi bi-phone"></i>
                            </div>
                            <div class="info-content">
                                <div class="info-label">Phone</div>
                                <div class="info-value">${user.phone}</div>
                            </div>
                        </div>

                        <div class="info-row balance-row">
                            <div class="info-icon">
                                <i class="bi bi-wallet2"></i>
                            </div>
                            <div class="info-content">
                                <div class="info-label">Balance</div>
                                <div class="info-value">${user.balance}</div>
                            </div>
                        </div>
                    </div>

                    <div class="action-buttons">
                        <a href="edit" class="btn-action btn-edit">
                            <i class="bi bi-pencil-square"></i>
                            Edit Profile
                        </a>
                        <a href="historybooking" class="btn-action btn-history">
                            <i class="bi bi-clock-history"></i>
                            Booking History
                        </a>
                        <a href="home" class="btn-action btn-back">
                            <i class="bi bi-arrow-left-circle"></i>
                            Back to Home
                        </a>
                    </div>
                </div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
        
        <script>
            document.addEventListener('DOMContentLoaded', function() {
                var alerts = document.querySelectorAll('.alert');
                
                if (alerts.length > 0) {
                    setTimeout(function() {
                        alerts.forEach(function(alert) {
                            var bsAlert = bootstrap.Alert.getInstance(alert);
                            
                            if (bsAlert) {
                                bsAlert.close();
                            } else {
                                new bootstrap.Alert(alert).close();
                            }
                        });
                    }, 3000);
                }
            });
        </script>
    </body>
</html>