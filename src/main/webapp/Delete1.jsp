<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %> 
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Xác nhận xóa phim - CinemaBooking</title>
    <link href="bootstrap.min.css" rel="stylesheet" type="text/css"/>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css">
    
    <style>
        /* ===== THEME: Lavender Rose → Oxford Blue ===== */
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
            margin: 0;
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

        /* ===== CONFIRMATION CONTAINER ===== */
        .confirmation-container {
            background: rgba(40, 40, 43, 0.95);
            padding: 50px 40px;
            border-radius: 24px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.4);
            backdrop-filter: blur(10px);
            animation: fadeIn 0.6s ease;
            max-width: 600px;
            margin: 60px auto;
            text-align: center;
        }

        .warning-icon {
            font-size: 72px;
            color: #ff6b6b;
            margin-bottom: 25px;
            animation: pulse 2s ease-in-out infinite;
        }

        @keyframes pulse {
            0%, 100% { transform: scale(1); opacity: 1; }
            50% { transform: scale(1.1); opacity: 0.8; }
        }

        .confirmation-title {
            color: #e0e0e0;
            font-size: 28px;
            font-weight: 600;
            margin-bottom: 20px;
        }

        .movie-title {
            color: #FDABDD;
            font-size: 32px;
            font-weight: 700;
            margin-bottom: 35px;
            padding: 20px;
            background: rgba(253, 171, 221, 0.1);
            border-radius: 12px;
            border: 2px solid rgba(253, 171, 221, 0.3);
            text-shadow: 0 2px 8px rgba(253, 171, 221, 0.3);
        }

        .warning-message {
            color: #a0a0a5;
            font-size: 15px;
            margin-bottom: 35px;
            line-height: 1.6;
        }

        /* ===== BUTTONS ===== */
        .button-group {
            display: flex;
            gap: 15px;
            justify-content: center;
            flex-wrap: wrap;
        }

        .btn-delete {
            background: linear-gradient(135deg, #ff6b6b, #ee5a6f);
            border: none;
            color: #fff;
            padding: 14px 40px;
            font-size: 16px;
            font-weight: 600;
            border-radius: 12px;
            transition: all 0.3s ease;
            box-shadow: 0 4px 15px rgba(255, 107, 107, 0.3);
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }

        .btn-delete:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 25px rgba(255, 107, 107, 0.4);
            background: linear-gradient(135deg, #ee5a6f, #ff6b6b);
            color: #fff;
        }

        .btn-cancel {
            background: rgba(60, 60, 65, 0.8);
            border: 2px solid rgba(139, 158, 255, 0.3);
            color: #e0e0e0;
            padding: 14px 40px;
            font-size: 16px;
            font-weight: 600;
            border-radius: 12px;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            text-decoration: none;
        }

        .btn-cancel:hover {
            transform: translateY(-3px);
            border-color: rgba(253, 171, 221, 0.5);
            background: rgba(60, 60, 65, 1);
            box-shadow: 0 8px 25px rgba(253, 171, 221, 0.2);
            color: #FDABDD;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-30px); }
            to { opacity: 1; transform: translateY(0); }
        }

        /* ===== RESPONSIVE ===== */
        @media (max-width: 768px) {
            .confirmation-container {
                padding: 35px 25px;
                margin: 30px 15px;
            }

            .warning-icon {
                font-size: 60px;
            }

            .confirmation-title {
                font-size: 24px;
            }

            .movie-title {
                font-size: 26px;
                padding: 15px;
            }

            .button-group {
                flex-direction: column;
                width: 100%;
            }

            .btn-delete,
            .btn-cancel {
                width: 100%;
                justify-content: center;
            }
        }

        @media (max-width: 576px) {
            .confirmation-title {
                font-size: 22px;
            }

            .movie-title {
                font-size: 22px;
            }

            .warning-message {
                font-size: 14px;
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
                        <a class="nav-link" href="moviemanage">Movie Management</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="logout">Logout</a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <!-- ===== CONFIRMATION CONTENT ===== -->
    <div class="container">
        <div class="confirmation-container">
            <div class="warning-icon">
                <i class="bi bi-exclamation-triangle-fill"></i>
            </div>
            
            <h2 class="confirmation-title">Bạn có chắc muốn xóa phim?</h2>
            
            <div class="movie-title">
                ${Detail.title}
            </div>
            
            <p class="warning-message">
                <i class="bi bi-info-circle"></i> 
                Hành động này không thể hoàn tác. Tất cả thông tin liên quan đến phim sẽ bị xóa vĩnh viễn.
            </p>
            
            <form action="detail" method="post">
                <input type="hidden" name="action" value="delete">
                <input type="hidden" name="pId" value="${Detail.movieId}">
                
                <div class="button-group">
                    <button type="submit" class="btn-delete">
                        <i class="bi bi-trash-fill"></i>
                        Xóa ngay
                    </button>
                    <a href="detail?action=detail&id=${Detail.movieId}" class="btn-cancel">
                        <i class="bi bi-x-circle-fill"></i>
                        Hủy bỏ
                    </a>
                </div>
            </form>
        </div>
    </div>

    <script src="bootstrap.bundle.min.js"></script>
</body>
</html>