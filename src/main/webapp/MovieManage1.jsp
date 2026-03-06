<%-- 
    Document   : Admin
    Created on : Oct 29, 2025, 8:07:55 PM
    Author     : ADMIN
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %> 
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Movie Management - CinemaBooking</title>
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

        .container-fluid {
            max-width: 1400px;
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

        /* ===== TABLE CONTAINER ===== */
        .table-container {
            background: rgba(40, 40, 43, 0.95);
            padding: 35px;
            border-radius: 24px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.4);
            backdrop-filter: blur(10px);
            animation: fadeIn 0.6s ease;
            margin-top: 30px;
            margin-bottom: 30px;
        }

        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 35px;
            flex-wrap: wrap;
            gap: 20px;
        }

        .page-title {
            color: #FDABDD;
            font-size: 32px;
            font-weight: 700;
            letter-spacing: 0.5px;
            text-shadow: 0 2px 8px rgba(253, 171, 221, 0.3);
            margin: 0;
        }

        /* ===== BUTTONS ===== */
        .btn-add-movie {
            background: linear-gradient(135deg, #10b981, #059669);
            border: none;
            border-radius: 12px;
            color: white;
            font-size: 15px;
            font-weight: 600;
            padding: 12px 24px;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }

        .btn-add-movie:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(16, 185, 129, 0.35);
            background: linear-gradient(135deg, #059669, #047857);
            color: white;
        }

        .btn-detail {
            background: linear-gradient(135deg, #FDABDD, #374A5A);
            border: none;
            border-radius: 8px;
            color: white;
            font-size: 13px;
            font-weight: 600;
            padding: 8px 16px;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 6px;
        }

        .btn-detail:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(253, 171, 221, 0.35);
            background: linear-gradient(135deg, #f8b2ce, #4a5d6e);
            color: white;
        }

        /* ===== STATISTICS ===== */
        .table-stats {
            display: flex;
            justify-content: center;
            gap: 25px;
            margin-bottom: 30px;
            flex-wrap: wrap;
        }

        .stat-card {
            background: rgba(60, 60, 65, 0.6);
            border: 2px solid rgba(139, 158, 255, 0.15);
            border-radius: 12px;
            padding: 15px 25px;
            text-align: center;
            min-width: 150px;
        }

        .stat-label {
            color: #a0a0a5;
            font-size: 13px;
            margin-bottom: 5px;
        }

        .stat-value {
            color: #FDABDD;
            font-size: 24px;
            font-weight: 700;
        }

        /* ===== TABLE STYLES ===== */
        .table-responsive {
            border-radius: 12px;
            overflow: hidden;
        }

        .table {
            margin-bottom: 0;
            background: rgba(60, 60, 65, 0.6);
            color: #e0e0e0;
        }

        .table thead {
            background: linear-gradient(135deg, rgba(253, 171, 221, 0.3), rgba(55, 74, 90, 0.3));
            border-bottom: 2px solid rgba(253, 171, 221, 0.4);
        }

        .table thead th {
            color: #FDABDD;
            font-weight: 600;
            text-transform: uppercase;
            font-size: 13px;
            letter-spacing: 0.5px;
            padding: 16px 12px;
            border: none;
            white-space: nowrap;
        }

        .table tbody tr {
            transition: all 0.2s ease;
            border-bottom: 1px solid rgba(139, 158, 255, 0.1);
        }

        .table tbody tr:hover {
            background: rgba(253, 171, 221, 0.1);
        }

        .table tbody td {
            padding: 14px 12px;
            vertical-align: middle;
            border: none;
            font-size: 14px;
        }

        /* ===== POSTER THUMBNAIL ===== */
        .poster-thumbnail {
            width: 50px;
            height: 70px;
            object-fit: cover;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.3);
            transition: transform 0.3s ease;
        }

        .poster-thumbnail:hover {
            transform: scale(2.5);
            z-index: 10;
            position: relative;
        }

        /* ===== STATUS BADGES ===== */
        .status-badge {
            display: inline-block;
            padding: 6px 14px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .status-showing {
            background: linear-gradient(135deg, #10b981, #059669);
            color: white;
        }

        .status-upcoming {
            background: linear-gradient(135deg, #3b82f6, #2563eb);
            color: white;
        }

        .status-stopped {
            background: linear-gradient(135deg, #ef4444, #dc2626);
            color: white;
        }

        /* ===== GENRE TAGS ===== */
        .genre-tags {
            display: flex;
            flex-wrap: wrap;
            gap: 6px;
        }

        .genre-tag {
            background: rgba(253, 171, 221, 0.2);
            color: #FDABDD;
            padding: 4px 10px;
            border-radius: 12px;
            font-size: 11px;
            font-weight: 500;
        }

        /* ===== DESCRIPTION TRUNCATE ===== */
        .description-text {
            max-width: 300px;
            overflow: hidden;
            text-overflow: ellipsis;
            white-space: nowrap;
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
        @media (max-width: 992px) {
            .table-container {
                padding: 25px 15px;
                border-radius: 16px;
                margin: 15px 10px;
            }

            .page-title {
                font-size: 26px;
            }

            .page-header {
                flex-direction: column;
                align-items: stretch;
            }

            .btn-add-movie {
                width: 100%;
                justify-content: center;
            }

            .table thead th {
                font-size: 11px;
                padding: 12px 8px;
            }

            .table tbody td {
                padding: 10px 8px;
                font-size: 13px;
            }

            .description-text {
                max-width: 200px;
            }
        }

        @media (max-width: 768px) {
            .page-title {
                font-size: 22px;
            }

            .table-stats {
                gap: 15px;
            }

            .stat-card {
                flex: 1 1 45%;
                min-width: 120px;
                padding: 12px 15px;
            }

            .stat-value {
                font-size: 20px;
            }

            .table {
                font-size: 12px;
            }

            .table thead th,
            .table tbody td {
                padding: 8px 6px;
                font-size: 11px;
            }

            .status-badge {
                font-size: 10px;
                padding: 4px 10px;
            }

            .btn-detail {
                font-size: 11px;
                padding: 6px 12px;
            }

            .poster-thumbnail {
                width: 40px;
                height: 56px;
            }

            .description-text {
                max-width: 150px;
            }
        }
    </style>
</head>
<body>
    <!-- ===== NAVBAR ===== -->
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow-sm">
        <div class="container-fluid">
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
                        <a class="nav-link" href="adminusers">Customer Management</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="home">Home</a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <!-- ===== TABLE CONTENT ===== -->
    <div class="container-fluid">
        <div class="table-container">
            <!-- Header with Add Button -->
            <div class="page-header">
                <h1 class="page-title">
                    <i class="bi bi-film"></i> Movie Management
                </h1>
                <a href="detail?action=add" class="btn-add-movie">
                    <i class="bi bi-plus-circle"></i> Thêm phim mới
                </a>
            </div>

            <c:if test="${not empty listMovieManage}">
                <!-- Statistics -->
                <div class="table-stats">
                    <div class="stat-card">
                        <div class="stat-label">Total Movies</div>
                        <div class="stat-value">${listMovieManage.size()}</div>
                    </div>
                </div>

                <!-- Table -->
                <div class="table-responsive">
                    <table class="table table-hover">
                        <thead>
                            <tr>
                                <th><i class="bi bi-hash"></i> ID</th>
                                <th><i class="bi bi-card-heading"></i> Title</th>
                                <th><i class="bi bi-tags-fill"></i> Genre</th>
                                <th><i class="bi bi-text-paragraph"></i> Description</th>
                                <th><i class="bi bi-clock-fill"></i> Duration</th>
                                <th><i class="bi bi-calendar-event"></i> Release Date</th>
                                <th><i class="bi bi-image-fill"></i> Poster</th>
                                <th><i class="bi bi-broadcast-pin"></i> Status</th>
                                <th><i class="bi bi-gear-fill"></i> Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="p" items="${listMovieManage}">
                                <tr>
                                    <td>${p.id}</td>
                                    <td><strong>${p.title}</strong></td>
                                    <td>
                                        <div class="genre-tags">
                                            <c:forEach var="genre" items="${p.genre.split(',')}">
                                                <span class="genre-tag">${genre.trim()}</span>
                                            </c:forEach>
                                        </div>
                                    </td>
                                    <td>
                                        <div class="description-text" title="${p.description}">
                                            ${p.description}
                                        </div>
                                    </td>
                                    <td>${p.duration} phút</td>
                                    <td>${p.releasedate}</td>
                                    <td>
                                        <img src="${p.poster}" alt="Poster" class="poster-thumbnail" 
                                             onerror="this.src='https://via.placeholder.com/50x70?text=No+Image'">
                                    </td>
                                    <td>
                                        <span class="status-badge 
                                            ${p.status == 'Đang chiếu' ? 'status-showing' : 
                                              p.status == 'Sắp chiếu' ? 'status-upcoming' : 'status-stopped'}">
                                            ${p.status}
                                        </span>
                                    </td>
                                    <td>
                                        <a href="detail?action=detail&id=${p.id}" class="btn-detail">
                                            <i class="bi bi-eye-fill"></i> Detail
                                        </a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </c:if>

            <!-- Empty State -->
            <c:if test="${empty listMovieManage}">
                <div class="empty-state">
                    <i class="bi bi-film"></i>
                    <h3>No Movies Found</h3>
                    <p>There are currently no movies in the system.</p>
                    <a href="detail?action=add" class="btn-add-movie" style="margin-top: 20px;">
                        <i class="bi bi-plus-circle"></i> Add Your First Movie
                    </a>
                </div>
            </c:if>
        </div>
    </div>

    <script src="bootstrap.bundle.min.js" type="text/javascript"></script>
</body>
</html>