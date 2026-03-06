<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - CinemaBooking</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css">
    
    <style>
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
            margin: 0;
            padding: 0;
        }

        .container {
            max-width: 1280px;
        }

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
        .navbar-nav .nav-link.active {
            color: #fff !important;
            border-bottom: 2px solid #FDABDD;
        }

        .dashboard-container {
            background: rgba(40, 40, 43, 0.95);
            padding: 40px;
            border-radius: 24px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.4);
            backdrop-filter: blur(10px);
            animation: fadeIn 0.6s ease;
            max-width: 900px;
            margin: 0 auto;
        }

        .page-title {
            text-align: center;
            margin-bottom: 35px;
            color: #FDABDD;
            font-size: 32px;
            font-weight: 700;
            letter-spacing: 0.5px;
            text-shadow: 0 2px 8px rgba(253, 171, 221, 0.3);
        }

        .subtitle {
            text-align: center;
            color: #a0a0a5;
            font-size: 16px;
            margin-top: -25px;
            margin-bottom: 40px;
        }

        .dashboard-cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 25px;
            margin-top: 30px;
        }

        .dashboard-card {
            background: rgba(60, 60, 65, 0.6);
            border: 2px solid rgba(139, 158, 255, 0.15);
            border-radius: 16px;
            padding: 30px 25px;
            text-align: center;
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
            text-decoration: none;
            color: inherit;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
        }

        .dashboard-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: linear-gradient(135deg, rgba(253, 171, 221, 0.1), rgba(55, 74, 90, 0.1));
            opacity: 0;
            transition: opacity 0.3s ease;
            z-index: 0;
        }

        .dashboard-card:hover {
            transform: translateY(-8px);
            border-color: rgba(253, 171, 221, 0.5);
            box-shadow: 0 12px 35px rgba(253, 171, 221, 0.25);
            background: rgba(60, 60, 65, 0.8);
        }

        .dashboard-card:hover::before {
            opacity: 1;
        }

        .dashboard-card:hover .card-icon {
            transform: scale(1.1) rotateY(360deg);
        }

        .dashboard-card * {
            position: relative;
            z-index: 1;
        }

        .card-icon {
            font-size: 60px;
            margin-bottom: 20px;
            transition: all 0.6s ease;
            display: inline-block;
        }

        /* Icon colors for each card */
        .dashboard-card:nth-child(1) .card-icon {
            color: #60a5fa;
            filter: drop-shadow(0 4px 12px rgba(96, 165, 250, 0.4));
        }

        .dashboard-card:nth-child(2) .card-icon {
            color: #f472b6;
            filter: drop-shadow(0 4px 12px rgba(244, 114, 182, 0.4));
        }

        .dashboard-card:nth-child(3) .card-icon {
            color: #a78bfa;
            filter: drop-shadow(0 4px 12px rgba(167, 139, 250, 0.4));
        }

        .card-title {
            font-size: 22px;
            font-weight: 600;
            color: #e0e0e0;
            margin-bottom: 8px;
        }

        .card-description {
            font-size: 14px;
            color: #a0a0a5;
            margin: 0;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-30px); }
            to { opacity: 1; transform: translateY(0); }
        }

        @media (max-width: 768px) {
            .dashboard-container {
                padding: 25px 20px;
                border-radius: 16px;
                margin: 0 10px;
            }

            .page-title {
                font-size: 26px;
                margin-bottom: 25px;
            }

            .subtitle {
                font-size: 14px;
                margin-bottom: 30px;
            }

            .dashboard-cards {
                grid-template-columns: 1fr;
                gap: 20px;
            }

            .dashboard-card {
                padding: 25px 20px;
            }

            .card-icon {
                font-size: 50px;
            }

            .card-title {
                font-size: 20px;
            }
        }

        @media (max-width: 576px) {
            .page-title {
                font-size: 24px;
            }

            .card-icon {
                font-size: 45px;
            }

            .card-title {
                font-size: 18px;
            }
        }
    </style>
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow-sm mb-4">
        <div class="container">
            <a class="navbar-brand fw-bold" href="home">🎬 CinemaBooking</a>

            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarMain">
                <span class="navbar-toggler-icon"></span>
            </button>

            <div class="collapse navbar-collapse" id="navbarMain">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item">
                        <a class="nav-link active" href="admin">Admin Dashboard</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="home">Back to Home</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="logout">Logout</a>
                    </li>
                </ul>
            </div>
        </nav>

    <!-- ===== DASHBOARD CONTENT ===== -->
    <div class="container py-4">
        <div class="dashboard-container">
            <h1 class="page-title">Admin Dashboard</h1>
            <p class="subtitle">Manage your cinema system efficiently</p>
            
            <div class="dashboard-cards">
                <!-- Customer Management Card -->
                <a href="adminusers" class="dashboard-card">
                    <div class="card-icon">
                        <i class="bi bi-people-fill"></i>
                    </div>
                    <h3 class="card-title">Customer</h3>
                    <p class="card-description">Manage user accounts and profiles</p>
                </a>

                <!-- Movie Management Card -->
                <a href="moviemanage" class="dashboard-card">
                    <div class="card-icon">
                        <i class="bi bi-film"></i>
                    </div>
                    <h3 class="card-title">Movie</h3>
                    <p class="card-description">Add, edit, and organize movies</p>
                </a>

                <!-- Room Management Card -->
                <a href="selectroommanage" class="dashboard-card">
                    <div class="card-icon">
                        <i class="bi bi-door-open-fill"></i>
                    </div>
                    <h3 class="card-title">Room</h3>
                    <p class="card-description">Configure cinema rooms and seats</p>
                </a>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>