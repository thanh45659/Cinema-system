<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chọn Phim - CinemaBooking</title>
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
        }

        .container {
            max-width: 900px;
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

        /* ===== MOVIE SELECTION CONTAINER ===== */
        .movie-container {
            background: rgba(40, 40, 43, 0.95);
            padding: 40px;
            border-radius: 24px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.4);
            backdrop-filter: blur(10px);
            animation: fadeIn 0.6s ease;
            margin-top: 30px;
            margin-bottom: 30px;
        }

        .page-header {
            text-align: center;
            margin-bottom: 35px;
        }

        .page-title {
            color: #FDABDD;
            font-size: 32px;
            font-weight: 700;
            letter-spacing: 0.5px;
            text-shadow: 0 2px 8px rgba(253, 171, 221, 0.3);
            margin-bottom: 10px;
        }

        .room-badge {
            display: inline-block;
            background: linear-gradient(135deg, rgba(253, 171, 221, 0.3), rgba(55, 74, 90, 0.3));
            border: 2px solid rgba(253, 171, 221, 0.4);
            border-radius: 20px;
            padding: 8px 20px;
            font-size: 16px;
            font-weight: 600;
            color: #FDABDD;
        }

        /* ===== MOVIE LIST ===== */
        .movie-list {
            display: flex;
            flex-direction: column;
            gap: 20px;
            margin-bottom: 30px;
        }

        .movie-item {
            background: rgba(60, 60, 65, 0.6);
            border: 2px solid rgba(139, 158, 255, 0.15);
            border-radius: 16px;
            padding: 20px 25px;
            text-decoration: none;
            color: inherit;
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .movie-item::before {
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

        .movie-item:hover {
            transform: translateX(10px);
            border-color: rgba(253, 171, 221, 0.5);
            box-shadow: 0 8px 25px rgba(253, 171, 221, 0.25);
            background: rgba(60, 60, 65, 0.8);
        }

        .movie-item:hover::before {
            opacity: 1;
        }

        .movie-item * {
            position: relative;
            z-index: 1;
        }

        .movie-content {
            flex: 1;
        }

        .movie-title {
            font-size: 20px;
            font-weight: 700;
            color: #FDABDD;
            margin-bottom: 8px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .movie-info {
            display: flex;
            align-items: center;
            gap: 15px;
            font-size: 14px;
            color: #a0a0a5;
        }

        .movie-info i {
            color: #FDABDD;
        }

        .movie-arrow {
            font-size: 24px;
            color: #FDABDD;
            transition: transform 0.3s ease;
        }

        .movie-item:hover .movie-arrow {
            transform: translateX(5px);
        }

        /* ===== BACK BUTTON ===== */
        .back-button {
            display: inline-flex;
            align-items: center;
            gap: 10px;
            background: rgba(60, 60, 65, 0.6);
            border: 2px solid rgba(139, 158, 255, 0.15);
            color: #e0e0e0;
            padding: 12px 24px;
            border-radius: 12px;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s ease;
        }

        .back-button:hover {
            background: rgba(60, 60, 65, 0.8);
            border-color: rgba(139, 158, 255, 0.5);
            color: #fff;
            transform: translateY(-2px);
        }

        .button-container {
            text-align: center;
            margin-top: 30px;
        }

        /* ===== EMPTY STATE ===== */
        .empty-state {
            text-align: center;
            padding: 60px 20px;
            color: #a0a0a5;
        }

        .empty-state i {
            font-size: 64px;
            margin-bottom: 20px;
            opacity: 0.5;
        }

        .empty-state h3 {
            color: #e0e0e0;
            margin-bottom: 10px;
        }

        /* ===== ANIMATIONS ===== */
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-30px); }
            to { opacity: 1; transform: translateY(0); }
        }

        /* ===== RESPONSIVE ===== */
        @media (max-width: 768px) {
            .movie-container {
                padding: 25px 20px;
                border-radius: 16px;
                margin: 15px 10px;
            }

            .page-title {
                font-size: 26px;
            }

            .room-badge {
                font-size: 14px;
                padding: 6px 16px;
            }

            .movie-item {
                padding: 16px 20px;
                flex-direction: column;
                align-items: flex-start;
                gap: 12px;
            }

            .movie-item:hover {
                transform: translateY(-5px);
            }

            .movie-title {
                font-size: 18px;
            }

            .movie-info {
                flex-wrap: wrap;
                font-size: 13px;
            }

            .movie-arrow {
                align-self: flex-end;
                font-size: 20px;
            }

            .back-button {
                width: 100%;
                justify-content: center;
            }
        }

        @media (max-width: 480px) {
            .page-title {
                font-size: 22px;
            }

            .movie-title {
                font-size: 16px;
            }

            .movie-info {
                font-size: 12px;
                gap: 10px;
            }

            .movie-item {
                padding: 14px 16px;
            }
        }
    </style>
</head>
<body>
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

    <!-- ===== MOVIE SELECTION ===== -->
    <div class="container">
        <div class="movie-container">
            <div class="page-header">
                <h1 class="page-title">
                    <i class="bi bi-film"></i> Chọn Phim
                </h1>
                <span class="room-badge">
                    <i class="bi bi-door-open-fill"></i> Phòng ${roomId}
                </span>
            </div>

            <c:if test="${not empty listMovies}">
                <div class="movie-list">
                    <c:forEach var="movie" items="${listMovies}">
                        <a href="seat?roomid=${roomId}&movieid=${movie.movieId}" class="movie-item">
                            <div class="movie-content">
                                <div class="movie-title">
                                    <i class="bi bi-play-circle-fill"></i>
                                    ${movie.title}
                                </div>
                                <div class="movie-info">
                                    <span>
                                        <i class="bi bi-clock-fill"></i>
                                        ${movie.duration} phút
                                    </span>
                                </div>
                            </div>
                            <i class="bi bi-arrow-right-circle-fill movie-arrow"></i>
                        </a>
                    </c:forEach>
                </div>
            </c:if>

            <!-- Empty State -->
            <c:if test="${empty listMovies}">
                <div class="empty-state">
                    <i class="bi bi-film"></i>
                    <h3>Không có phim nào</h3>
                    <p>Hiện tại không có phim nào đang chiếu trong phòng này.</p>
                </div>
            </c:if>

            <!-- Back Button -->
            <div class="button-container">
                <a href="selectroommanage" class="back-button">
                    <i class="bi bi-arrow-left-circle-fill"></i>
                    Quay lại chọn phòng
                </a>
            </div>
        </div>
    </div>

    <script src="bootstrap.bundle.min.js" type="text/javascript"></script>
</body>
</html>