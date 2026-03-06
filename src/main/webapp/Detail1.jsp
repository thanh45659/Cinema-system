<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chi tiết phim - CinemaBooking</title>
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
            max-width: 1200px;
        }

        /* ===== NAVBAR ===== */
        .navbar {
            background: linear-gradient(90deg, #374A5A, #FDABDD);
            border-bottom: 2px solid rgba(255,255,255,0.2);
            margin-bottom: 30px;
        }
        .navbar-brand {
            color: #fff !important;
            text-shadow: 0 1px 6px rgba(0,0,0,.4);
        }
        .navbar .text-muted {
            color: #f8fafc !important;
        }
        .navbar a {
            color: #f8fafc !important;
            text-decoration: none;
            transition: color 0.3s ease;
        }
        .navbar a:hover {
            color: #FDABDD !important;
        }

        /* ===== PAGE HEADER ===== */
        .page-title {
            color: #FDABDD;
            font-size: 32px;
            font-weight: 700;
            letter-spacing: 0.5px;
            text-shadow: 0 2px 8px rgba(253, 171, 221, 0.3);
            margin-bottom: 30px;
        }

        /* ===== ALERT ===== */
        .alert-danger {
            background: rgba(220, 38, 38, 0.2);
            color: #fca5a5;
            border: 2px solid rgba(220, 38, 38, 0.4);
            border-radius: 12px;
        }

        /* ===== MOVIE DETAIL CONTAINER ===== */
        .movie-detail-container {
            background: rgba(40, 40, 43, 0.95);
            backdrop-filter: blur(10px);
            padding: 35px;
            border-radius: 24px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.4);
            border: 2px solid rgba(139, 158, 255, 0.15);
            animation: fadeIn 0.6s ease;
            margin-bottom: 30px;
        }

        /* ===== POSTER IMAGE ===== */
        .poster-container {
            position: relative;
        }

        .poster-image {
            width: 100%;
            border-radius: 16px;
            box-shadow: 0 12px 40px rgba(0, 0, 0, 0.4);
            transition: transform 0.3s ease;
        }

        .poster-image:hover {
            transform: scale(1.02);
        }

        /* ===== INFO TABLE ===== */
        .info-table {
            background: rgba(60, 60, 65, 0.6);
            border-radius: 16px;
            overflow: hidden;
            border: 2px solid rgba(139, 158, 255, 0.15);
        }

        .info-table tr {
            border-bottom: 1px solid rgba(139, 158, 255, 0.1);
        }

        .info-table tr:last-child {
            border-bottom: none;
        }

        .info-table th {
            background: rgba(253, 171, 221, 0.2);
            color: #FDABDD;
            font-weight: 600;
            padding: 14px 18px;
            width: 35%;
            border: none;
            font-size: 14px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .info-table td {
            color: #e0e0e0;
            padding: 14px 18px;
            border: none;
            font-size: 15px;
        }

        /* ===== BADGES ===== */
        .status-badge {
            display: inline-block;
            padding: 6px 14px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .badge-success {
            background: linear-gradient(135deg, #10b981, #059669);
            color: white;
        }

        .badge-danger {
            background: linear-gradient(135deg, #ef4444, #dc2626);
            color: white;
        }

        /* ===== ACTION BUTTONS ===== */
        .action-buttons {
            display: flex;
            gap: 12px;
            margin-top: 15px;
        }

        .btn-delete {
            background: linear-gradient(135deg, #ef4444, #dc2626);
            border: none;
            border-radius: 10px;
            color: white;
            font-size: 14px;
            font-weight: 600;
            padding: 10px 20px;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }

        .btn-delete:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(239, 68, 68, 0.35);
            color: white;
        }

        .btn-update {
            background: linear-gradient(135deg, #f59e0b, #d97706);
            border: none;
            border-radius: 10px;
            color: white;
            font-size: 14px;
            font-weight: 600;
            padding: 10px 20px;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }

        .btn-update:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(245, 158, 11, 0.35);
            color: white;
        }

        .btn-back {
            background: rgba(60, 60, 65, 0.6);
            border: 2px solid rgba(139, 158, 255, 0.15);
            color: #e0e0e0;
            padding: 12px 24px;
            border-radius: 12px;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }

        .btn-back:hover {
            background: rgba(60, 60, 65, 0.8);
            border-color: rgba(139, 158, 255, 0.5);
            color: #fff;
            transform: translateY(-2px);
        }

        /* ===== GENRE TAGS ===== */
        .genre-tags {
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
        }

        .genre-tag {
            background: rgba(253, 171, 221, 0.2);
            color: #FDABDD;
            padding: 6px 14px;
            border-radius: 12px;
            font-size: 12px;
            font-weight: 600;
        }

        /* ===== SEAT INFO BAR ===== */
        .seat-info-bar {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .progress-bar-custom {
            flex: 1;
            height: 10px;
            background: rgba(60, 60, 65, 0.6);
            border-radius: 10px;
            overflow: hidden;
        }

        .progress-fill {
            height: 100%;
            background: linear-gradient(135deg, #10b981, #059669);
            transition: width 0.3s ease;
        }

        .progress-fill.full {
            background: linear-gradient(135deg, #ef4444, #dc2626);
        }

        /* ===== ANIMATIONS ===== */
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-30px); }
            to { opacity: 1; transform: translateY(0); }
        }

        /* ===== RESPONSIVE ===== */
        @media (max-width: 768px) {
            .movie-detail-container {
                padding: 25px 20px;
                border-radius: 16px;
            }

            .page-title {
                font-size: 26px;
            }

            .info-table th,
            .info-table td {
                padding: 10px 14px;
                font-size: 13px;
            }

            .info-table th {
                width: 40%;
            }

            .action-buttons {
                flex-direction: column;
            }

            .btn-delete,
            .btn-update {
                width: 100%;
                justify-content: center;
            }

            .btn-back {
                width: 100%;
                justify-content: center;
            }

            .genre-tags {
                justify-content: flex-start;
            }
        }

        @media (max-width: 576px) {
            .page-title {
                font-size: 22px;
            }

            .info-table th {
                font-size: 11px;
            }

            .info-table td {
                font-size: 12px;
            }

            .action-buttons {
                gap: 10px;
            }
        }
    </style>
</head>
<body>
    <!-- ===== NAVBAR ===== -->
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow-sm">
        <div class="container">
            <a class="navbar-brand fw-bold" href="admin">
                <i class="bi bi-grid-3x3-gap-fill"></i> Admin Panel
            </a>

            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarMain">
                <span class="navbar-toggler-icon"></span>
            </button>

            <div class="collapse navbar-collapse" id="navbarMain">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item">
                        <span class="text-muted me-3">
                            <i class="bi bi-person-circle"></i> Xin chào, ${sessionScope.user.username}
                        </span>
                    </li>
                    <li class="nav-item">
                        <a href="logout">
                            <i class="bi bi-box-arrow-right"></i> Logout
                        </a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container mt-4">
        <h2 class="page-title">
            <i class="bi bi-film"></i> Chi tiết phim
        </h2>

        <c:if test="${empty Detail}">
            <div class="alert alert-danger">
                <i class="bi bi-exclamation-triangle-fill"></i> Không tìm thấy thông tin phim.
            </div>
        </c:if>

        <c:if test="${not empty Detail}">
            <div class="movie-detail-container">
                <div class="row">
                    <!-- Poster Column -->
                    <div class="col-md-4 mb-4 mb-md-0">
                        <div class="poster-container">
                            <img src="${Detail.poster}" 
                                 class="poster-image" 
                                 alt="Poster phim"
                                 onerror="this.src='https://via.placeholder.com/300x450?text=No+Poster'">
                        </div>
                    </div>

                    <!-- Info Column -->
                    <div class="col-md-8">
                        <table class="info-table table table-borderless">
                            <tr>
                                <th><i class="bi bi-hash"></i> ID phim</th>
                                <td>${Detail.movieId}</td>
                            </tr>
                            <tr>
                                <th><i class="bi bi-card-heading"></i> Tên phim</th>
                                <td><strong>${Detail.title}</strong></td>
                            </tr>
                            <tr>
                                <th><i class="bi bi-tags-fill"></i> Thể loại</th>
                                <td>
                                    <div class="genre-tags">
                                        <c:forEach var="genre" items="${Detail.genre.split(',')}">
                                            <span class="genre-tag">${genre.trim()}</span>
                                        </c:forEach>
                                    </div>
                                </td>
                            </tr>
                            <tr>
                                <th><i class="bi bi-text-paragraph"></i> Mô tả</th>
                                <td>${Detail.description}</td>
                            </tr>
                            <tr>
                                <th><i class="bi bi-clock-fill"></i> Thời lượng</th>
                                <td>${Detail.duration} phút</td>
                            </tr>
                            <tr>
                                <th><i class="bi bi-door-open-fill"></i> Phòng chiếu</th>
                                <td><strong>${Detail.roomname}</strong></td>
                            </tr>
                            <tr>
                                <th><i class="bi bi-broadcast-pin"></i> Trạng thái</th>
                                <td>
                                    <span class="status-badge ${Detail.status == 'Đang chiếu' ? 'badge-success' : 'badge-danger'}">
                                        ${Detail.status}
                                    </span>
                                </td>
                            </tr>
                            <tr>
                                <th><i class="bi bi-calendar-event"></i> Bắt đầu</th>
                                <td>${Detail.starttime}</td>
                            </tr>
                            <tr>
                                <th><i class="bi bi-calendar-check"></i> Kết thúc</th>
                                <td>${Detail.endtime}</td>
                            </tr>
                            <tr>
                                <th><i class="bi bi-people-fill"></i> Số lượng ghế</th>
                                <td>${Detail.capacity} ghế</td>
                            </tr>
                            <tr>
                                <th><i class="bi bi-bookmark-check-fill"></i> Ghế đã đặt</th>
                                <td>
                                    <div class="seat-info-bar">
                                        <span><strong>${Detail.seatsBooked}</strong> / ${Detail.capacity}</span>
                                        <div class="progress-bar-custom">
                                            <div class="progress-fill ${Detail.seatsBooked == Detail.capacity ? 'full' : ''}" 
                                                 style="width: ${(Detail.seatsBooked * 100.0) / Detail.capacity}%"></div>
                                        </div>
                                        <span class="status-badge ${Detail.seatsBooked == Detail.capacity ? 'badge-danger' : 'badge-success'}">
                                            ${Detail.seatsBooked == Detail.capacity ? 'Đầy' : 'Còn chỗ'}
                                        </span>
                                    </div>
                                </td>
                            </tr>
                        </table>

                        <!-- Action Buttons -->
                        <div class="action-buttons">
                            <a href="detail?action=update&id=${Detail.movieId}" class="btn-update">
                                <i class="bi bi-pencil-square"></i> Cập nhật
                            </a>
                            <a href="detail?action=delete&id=${Detail.movieId}" class="btn-delete" 
                               onclick="return confirm('Bạn có chắc muốn xóa phim này?')">
                                <i class="bi bi-trash-fill"></i> Xóa
                            </a>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Back Button -->
            <a href="moviemanage" class="btn-back">
                <i class="bi bi-arrow-left-circle-fill"></i> Quay về danh sách phim
            </a>
        </c:if>
    </div>

    <script src="bootstrap.bundle.min.js" type="text/javascript"></script>
    <script>
        document.querySelectorAll('.seat').forEach(button => {
            button.addEventListener('click', function () {
                const seat = this.dataset.seat;
                const price = this.dataset.price;
                const booked = this.dataset.booked === "true";

                document.getElementById('selected-seat').textContent = seat;
                document.getElementById('selected-price').textContent = price;
                document.getElementById('selected-status').textContent = booked ? "Đã đặt" : "Còn trống";
                document.getElementById('seat-info').style.display = "block";

                if (booked) {
                    alert(`Ghế ${seat} đã được đặt!`);
                }
            });
        });
    </script>
</body>
</html>