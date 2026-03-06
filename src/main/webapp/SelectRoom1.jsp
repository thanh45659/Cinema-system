<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chọn Phòng - CinemaBooking</title>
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
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }

        /* ===== NAVBAR ===== */
        .navbar {
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            background: linear-gradient(90deg, #374A5A, #FDABDD);
            border-bottom: 2px solid rgba(255,255,255,0.2);
            z-index: 1000;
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

        /* ===== ROOM SELECTION CONTAINER ===== */
        .room-container {
            background: rgba(40, 40, 43, 0.95);
            padding: 50px 40px;
            border-radius: 24px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.4);
            backdrop-filter: blur(10px);
            animation: fadeIn 0.6s ease;
            max-width: 800px;
            width: 100%;
            margin-top: 80px;
        }

        .page-title {
            text-align: center;
            margin-bottom: 15px;
            color: #FDABDD;
            font-size: 36px;
            font-weight: 700;
            letter-spacing: 0.5px;
            text-shadow: 0 2px 8px rgba(253, 171, 221, 0.3);
        }

        .subtitle {
            text-align: center;
            color: #a0a0a5;
            font-size: 16px;
            margin-bottom: 45px;
        }

        /* ===== ROOM GRID ===== */
        .room-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 25px;
            margin-bottom: 30px;
        }

        /* ===== ROOM BUTTON ===== */
        .room-btn {
            background: rgba(60, 60, 65, 0.6);
            border: 2px solid rgba(139, 158, 255, 0.15);
            border-radius: 16px;
            padding: 35px 25px;
            cursor: pointer;
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
            color: #e0e0e0;
            font-size: 16px;
            font-weight: 600;
            text-align: center;
        }

        .room-btn::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: linear-gradient(135deg, rgba(253, 171, 221, 0.2), rgba(55, 74, 90, 0.2));
            opacity: 0;
            transition: opacity 0.3s ease;
            z-index: 0;
        }

        .room-btn:hover {
            transform: translateY(-8px);
            border-color: rgba(253, 171, 221, 0.5);
            box-shadow: 0 12px 35px rgba(253, 171, 221, 0.25);
            background: rgba(60, 60, 65, 0.8);
        }

        .room-btn:hover::before {
            opacity: 1;
        }

        .room-btn:active {
            transform: translateY(-4px);
        }

        .room-btn * {
            position: relative;
            z-index: 1;
        }

        .room-icon {
            font-size: 48px;
            margin-bottom: 15px;
            background: linear-gradient(135deg, #FDABDD 0%, #374A5A 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            display: block;
        }

        .room-name {
            font-size: 22px;
            font-weight: 700;
            color: #FDABDD;
            margin-bottom: 8px;
        }

        .room-capacity {
            font-size: 13px;
            color: #a0a0a5;
        }

        /* ===== ANIMATIONS ===== */
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-30px); }
            to { opacity: 1; transform: translateY(0); }
        }

        /* ===== RESPONSIVE ===== */
        @media (max-width: 768px) {
            body {
                padding: 10px;
            }

            .room-container {
                padding: 35px 25px;
                border-radius: 16px;
                margin-top: 70px;
            }

            .page-title {
                font-size: 28px;
                margin-bottom: 10px;
            }

            .subtitle {
                font-size: 14px;
                margin-bottom: 35px;
            }

            .room-grid {
                grid-template-columns: 1fr;
                gap: 20px;
            }

            .room-btn {
                padding: 30px 20px;
            }

            .room-icon {
                font-size: 40px;
            }

            .room-name {
                font-size: 20px;
            }
        }

        @media (max-width: 480px) {
            .page-title {
                font-size: 24px;
            }

            .room-icon {
                font-size: 36px;
            }

            .room-name {
                font-size: 18px;
            }

            .room-btn {
                padding: 25px 15px;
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

    <!-- ===== ROOM SELECTION ===== -->
    <div class="room-container">
        <h1 class="page-title">
            <i class="bi bi-door-open-fill"></i> Chọn Phòng Chiếu
        </h1>
        <p class="subtitle">Vui lòng chọn phòng để xem danh sách phim</p>

        <form action="movie1" method="get">
            <div class="room-grid">
                <!-- Room 1 -->
                <button type="submit" name="roomid" value="1" class="room-btn">
                    <i class="bi bi-film room-icon"></i>
                    <div class="room-name">Room 1</div>
                    <div class="room-capacity">
                        <i class="bi bi-person-fill"></i> Standard Cinema
                    </div>
                </button>

                <!-- Room 2 -->
                <button type="submit" name="roomid" value="2" class="room-btn">
                    <i class="bi bi-star-fill room-icon"></i>
                    <div class="room-name">Room 2</div>
                    <div class="room-capacity">
                        <i class="bi bi-person-fill"></i> Premium Cinema
                    </div>
                </button>

                <!-- Room 3 -->
                <button type="submit" name="roomid" value="3" class="room-btn">
                    <i class="bi bi-badge-vr-fill room-icon"></i>
                    <div class="room-name">Room 3</div>
                    <div class="room-capacity">
                        <i class="bi bi-person-fill"></i> VIP Cinema
                    </div>
                </button>

                <!-- Room 4 -->
                <button type="submit" name="roomid" value="4" class="room-btn">
                    <i class="bi bi-lightning-charge-fill room-icon"></i>
                    <div class="room-name">Room 4</div>
                    <div class="room-capacity">
                        <i class="bi bi-person-fill"></i> IMAX Cinema
                    </div>
                </button>
            </div>
        </form>
    </div>

    <script src="bootstrap.bundle.min.js" type="text/javascript"></script>
</body>
</html>