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
    <title>Customer Management - CinemaBooking</title>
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

        .page-title {
            text-align: center;
            margin-bottom: 35px;
            color: #FDABDD;
            font-size: 32px;
            font-weight: 700;
            letter-spacing: 0.5px;
            text-shadow: 0 2px 8px rgba(253, 171, 221, 0.3);
        }

        .table-stats {
            display: flex;
            justify-content: center;
            gap: 30px;
            margin-bottom: 25px;
            flex-wrap: wrap;
        }

        .stat-card {
            background: rgba(60, 60, 65, 0.6);
            border: 2px solid rgba(139, 158, 255, 0.15);
            border-radius: 12px;
            padding: 15px 25px;
            text-align: center;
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
            transform: scale(1.01);
        }

        .table tbody td {
            padding: 14px 12px;
            vertical-align: middle;
            border: none;
            font-size: 14px;
        }

        /* ===== BADGES ===== */
        .role-badge {
            display: inline-block;
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .role-admin {
            background: linear-gradient(135deg, #f59e0b, #d97706);
            color: white;
        }

        .role-user {
            background: linear-gradient(135deg, #3b82f6, #2563eb);
            color: white;
        }

        /* ===== BALANCE DISPLAY ===== */
        .balance {
            color: #10b981;
            font-weight: 600;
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

            .table thead th {
                font-size: 11px;
                padding: 12px 8px;
            }

            .table tbody td {
                padding: 10px 8px;
                font-size: 13px;
            }

            .stat-card {
                padding: 12px 20px;
            }

            .stat-value {
                font-size: 20px;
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
            }

            /* Make table scrollable on mobile */
            .table-responsive {
                border-radius: 8px;
            }

            .table {
                font-size: 12px;
            }

            .table thead th,
            .table tbody td {
                padding: 8px 6px;
                font-size: 11px;
            }

            .role-badge {
                font-size: 10px;
                padding: 4px 8px;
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
                        <a class="nav-link" href="moviemanage">Movie Management</a>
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
            <h1 class="page-title">
                <i class="bi bi-people-fill"></i> Customer Management
            </h1>

            <c:if test="${not empty listCustomers}">
                <!-- Statistics -->
                <div class="table-stats">
                    <div class="stat-card">
                        <div class="stat-label">Total Customers</div>
                        <div class="stat-value">${listCustomers.size()}</div>
                    </div>
                </div>

                <!-- Table -->
                <div class="table-responsive">
                    <table class="table table-hover">
                        <thead>
                            <tr>
                                <th><i class="bi bi-hash"></i> ID</th>
                                <th><i class="bi bi-person"></i> Username</th>
                                <th><i class="bi bi-person-badge"></i> Full Name</th>
                                <th><i class="bi bi-envelope"></i> Email</th>
                                <th><i class="bi bi-shield-check"></i> Role</th>
                                <th><i class="bi bi-telephone"></i> Phone</th>
                                <th><i class="bi bi-calendar-plus"></i> Created At</th>
                                <th><i class="bi bi-wallet2"></i> Balance</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="p" items="${listCustomers}">
                                <tr>
                                    <td>${p.id}</td>
                                    <td><strong>${p.username}</strong></td>
                                    <td>${p.fullname}</td>
                                    <td>${p.email}</td>
                                    <td>
                                        <span class="role-badge ${p.role == 'admin' ? 'role-admin' : 'role-user'}">
                                            ${p.role}
                                        </span>
                                    </td>
                                    <td>${p.phone}</td>
                                    <td>${p.createdat}</td>
                                    <td class="balance">${p.balance} VND</td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </c:if>

            <!-- Empty State -->
            <c:if test="${empty listCustomers}">
                <div class="empty-state">
                    <i class="bi bi-inbox"></i>
                    <h3>No Customers Found</h3>
                    <p>There are currently no customers in the system.</p>
                </div>
            </c:if>
        </div>
    </div>

    <script src="bootstrap.bundle.min.js" type="text/javascript"></script>
</body>
</html>