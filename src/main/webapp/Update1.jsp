<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Cập nhật phim - CinemaBooking</title>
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
            max-width: 1000px;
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

        /* ===== FORM CONTAINER ===== */
        .form-container {
            background: rgba(40, 40, 43, 0.95);
            padding: 40px;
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

        /* ===== FORM ELEMENTS ===== */
        .form-label {
            color: #e0e0e0;
            font-weight: 500;
            margin-bottom: 8px;
        }

        .form-label .text-danger {
            color: #ff6b9d !important;
        }

        .form-control, .form-select {
            background: rgba(60, 60, 65, 0.6);
            border: 2px solid rgba(139, 158, 255, 0.15);
            border-radius: 12px;
            color: #e0e0e0;
            padding: 12px 16px;
            transition: all 0.3s ease;
        }

        .form-control:focus, .form-select:focus {
            outline: none;
            border-color: rgba(253, 171, 221, 0.5);
            background: rgba(60, 60, 65, 0.8);
            box-shadow: 0 0 0 3px rgba(253, 171, 221, 0.1);
            color: #e0e0e0;
        }

        .form-control::placeholder {
            color: #888;
        }

        .form-control[readonly] {
            background-color: rgba(60, 60, 65, 0.4);
            cursor: not-allowed;
        }

        .form-select option {
            background: #2a2a2d;
            color: #e0e0e0;
        }

        .form-text {
            color: #a0a0a5;
            font-size: 13px;
            margin-top: 6px;
            display: block;
        }

        textarea.form-control {
            resize: vertical;
            min-height: 100px;
        }

        /* ===== MULTI-SELECT GENRE ===== */
        .form-select[multiple] {
            height: auto;
            padding: 8px;
        }

        .form-select[multiple] option {
            padding: 10px 12px;
            border-radius: 8px;
            margin-bottom: 4px;
            cursor: pointer;
            transition: all 0.2s ease;
        }

        .form-select[multiple] option:hover {
            background: rgba(253, 171, 221, 0.2);
        }

        .form-select[multiple] option:checked {
            background: linear-gradient(135deg, #FDABDD 0%, #374A5A 100%) !important;
            color: white !important;
            font-weight: 500;
        }

        /* ===== ALERT STYLES ===== */
        .alert {
            background: rgba(60, 60, 65, 0.8);
            border-radius: 16px;
            border: 2px solid;
            animation: slideDown 0.4s ease;
        }

        .alert-danger {
            border-color: rgba(220, 38, 38, 0.4);
            color: #fca5a5;
        }

        .alert-danger .alert-heading {
            color: #fca5a5;
        }

        .alert-danger hr {
            border-color: rgba(220, 38, 38, 0.3);
            margin: 15px 0;
        }

        .error-detail {
            font-family: 'Courier New', monospace;
            background: rgba(40, 40, 43, 0.6);
            padding: 15px;
            border-radius: 10px;
            margin-top: 10px;
            color: #fca5a5;
            font-size: 13px;
            line-height: 1.8;
            white-space: pre-line;
        }

        .btn-close {
            filter: brightness(0) invert(1);
            opacity: 0.8;
        }

        .btn-close:hover {
            opacity: 1;
        }

        /* ===== BUTTONS ===== */
        .btn-primary {
            background: linear-gradient(135deg, #FDABDD 0%, #374A5A 100%);
            border: none;
            border-radius: 12px;
            color: white;
            font-size: 16px;
            font-weight: 600;
            padding: 12px 28px;
            transition: all 0.3s ease;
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
            padding: 12px 28px;
            border-radius: 12px;
            transition: all 0.3s ease;
        }

        .btn-secondary:hover {
            background: rgba(60, 60, 65, 0.8);
            border-color: rgba(139, 158, 255, 0.5);
            color: #fff;
            transform: translateY(-2px);
        }

        .form-actions {
            margin-top: 35px;
            display: flex;
            gap: 15px;
            justify-content: center;
        }

        /* ===== ANIMATIONS ===== */
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-30px); }
            to { opacity: 1; transform: translateY(0); }
        }

        @keyframes slideDown {
            from { opacity: 0; transform: translateY(-20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        /* ===== RESPONSIVE ===== */
        @media (max-width: 768px) {
            .form-container {
                padding: 25px 20px;
                border-radius: 16px;
                margin: 15px 10px;
            }

            .page-title {
                font-size: 26px;
                margin-bottom: 25px;
            }

            .form-control, .form-select {
                padding: 10px 14px;
                font-size: 15px;
            }

            .btn-primary, .btn-secondary {
                padding: 10px 20px;
                font-size: 15px;
            }

            .form-actions {
                flex-direction: column;
            }

            .form-actions .btn {
                width: 100%;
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
                        <a class="nav-link" href="home">Home</a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <!-- ===== FORM CONTENT ===== -->
    <div class="container">
        <div class="form-container">
            <h1 class="page-title">
                <i class="bi bi-pencil-square"></i> Cập nhật phim
            </h1>

            <!-- Error Alert -->
            <c:if test="${not empty error}">
                <div class="alert alert-danger alert-dismissible fade show" role="alert">
                    <h5 class="alert-heading">
                        <i class="bi bi-exclamation-triangle-fill"></i> Không thể cập nhật phim!
                    </h5>
                    <hr>
                    <div class="error-detail">${error}</div>
                    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                </div>
            </c:if>

            <!-- Form -->
            <form action="detail" method="post">
                <input type="hidden" name="action" value="update">

                <!-- Movie ID - readonly -->
                <div class="mb-3">
                    <label class="form-label">
                        <i class="bi bi-hash"></i> Movie ID
                    </label>
                    <input type="number" class="form-control" name="dMovieId" 
                           value="${Detail.movieId}" readonly>
                </div>

                <!-- Title -->
                <div class="mb-3">
                    <label class="form-label">
                        <i class="bi bi-card-heading"></i> Title 
                        <span class="text-danger">*</span>
                    </label>
                    <input type="text" class="form-control" name="dTitle" 
                           value="${Detail.title}" required placeholder="Nhập tên phim">
                </div>

                <!-- Genre - Multiple select -->
                <div class="mb-3">
                    <label class="form-label">
                        <i class="bi bi-tags-fill"></i> Genre 
                        <span class="text-danger">*</span>
                    </label>
                    <select class="form-select" name="dGenre" multiple required size="6">
                        <c:forEach var="g" items="${listGenre}">
                            <c:set var="isSelected" value="false" />
                            <c:forEach var="selectedId" items="${selectedGenres}">
                                <c:if test="${selectedId == g.genreId}">
                                    <c:set var="isSelected" value="true" />
                                </c:if>
                            </c:forEach>
                            <option value="${g.genreId}" ${isSelected ? 'selected' : ''}>
                                ${g.genreName}
                            </option>
                        </c:forEach>
                    </select>
                    <small class="form-text">
                        <i class="bi bi-info-circle"></i> Giữ Ctrl (Windows) hoặc Cmd (Mac) để chọn nhiều thể loại
                    </small>
                </div>

                <!-- Description -->
                <div class="mb-3">
                    <label class="form-label">
                        <i class="bi bi-text-paragraph"></i> Description 
                        <span class="text-danger">*</span>
                    </label>
                    <textarea class="form-control" name="dDescription" rows="3" required placeholder="Nhập mô tả phim">${Detail.description}</textarea>
                </div>

                <!-- Duration -->
                <div class="mb-3">
                    <label class="form-label">
                        <i class="bi bi-clock-fill"></i> Duration (phút) 
                        <span class="text-danger">*</span>
                    </label>
                    <input type="number" class="form-control" id="dDuration" name="dDuration" 
                           value="${Detail.duration}" min="1" required placeholder="Ví dụ: 120">
                </div>

                <!-- Room -->
                <div class="mb-3">
                    <label class="form-label">
                        <i class="bi bi-door-open-fill"></i> Room 
                        <span class="text-danger">*</span>
                    </label>
                    <select class="form-select" name="dRoomId" required>
                        <option value="">-- Chọn phòng chiếu --</option>
                        <c:forEach var="r" items="${listRoom}">
                            <option value="${r.roomId}" ${Detail.roomname == r.roomName ? 'selected' : ''}>
                                ${r.roomName}
                            </option>
                        </c:forEach>
                    </select>
                </div>

                <!-- Status -->
                <div class="mb-3">
                    <label class="form-label">
                        <i class="bi bi-broadcast-pin"></i> Status 
                        <span class="text-danger">*</span>
                    </label>
                    <select class="form-select" name="dStatus" required>
                        <option value="Đang chiếu" ${Detail.status == 'Đang chiếu' ? 'selected' : ''}>Đang chiếu</option>
                        <option value="Sắp chiếu" ${Detail.status == 'Sắp chiếu' ? 'selected' : ''}>Sắp chiếu</option>
                        <option value="Ngừng chiếu" ${Detail.status == 'Ngừng chiếu' ? 'selected' : ''}>Ngừng chiếu</option>
                    </select>
                </div>

                <!-- Start Time -->
                <div class="mb-3">
                    <label class="form-label">
                        <i class="bi bi-calendar-event"></i> Start Time 
                        <span class="text-danger">*</span>
                    </label>
                    <input 
                        type="datetime-local" 
                        class="form-control" 
                        id="dStartTime"
                        name="dStartTime" 
                        required
                        onkeydown="return false;"
                        value="<c:out value='${fn:substring(Detail.starttime, 0, 16)}'/>">
                </div>

                <!-- End Time - Readonly, tự động tính -->
                <div class="mb-3">
                    <label class="form-label">
                        <i class="bi bi-calendar-check"></i> End Time (Tự động tính)
                    </label>
                    <input 
                        type="datetime-local" 
                        class="form-control" 
                        id="dEndTime"
                        name="dEndTime" 
                        required
                        readonly
                        value="<c:out value='${fn:substring(Detail.endtime, 0, 16)}'/>">
                    <small class="form-text">
                        <i class="bi bi-info-circle"></i> Thời gian kết thúc = Thời gian bắt đầu + Thời lượng phim
                    </small>
                </div>

                <!-- Poster URL -->
                <div class="mb-3">
                    <label class="form-label">
                        <i class="bi bi-image-fill"></i> Poster URL 
                        <span class="text-danger">*</span>
                    </label>
                    <input type="text" class="form-control" name="dPoster" 
                           value="${Detail.poster}" required
                           placeholder="https://example.com/poster.jpg">
                </div>

                <!-- Action Buttons -->
                <div class="form-actions">
                    <button type="submit" class="btn btn-primary">
                        <i class="bi bi-check-circle"></i> Cập nhật
                    </button>
                    <a href="moviemanage" class="btn btn-secondary">
                        <i class="bi bi-x-circle"></i> Hủy
                    </a>
                </div>
            </form>
        </div>
    </div>

    <!-- JavaScript -->
    <script>
        function calculateEndTime() {
            const startTimeInput = document.getElementById('dStartTime');
            const durationInput = document.getElementById('dDuration');
            const endTimeInput = document.getElementById('dEndTime');

            const startTime = startTimeInput.value;
            const duration = parseInt(durationInput.value);

            if (startTime && duration > 0) {
                const startDate = new Date(startTime);
                startDate.setMinutes(startDate.getMinutes() + duration);
                
                const year = startDate.getFullYear();
                const month = String(startDate.getMonth() + 1).padStart(2, '0');
                const day = String(startDate.getDate()).padStart(2, '0');
                const hours = String(startDate.getHours()).padStart(2, '0');
                const minutes = String(startDate.getMinutes()).padStart(2, '0');
                
                const endTimeString = year + '-' + month + '-' + day + 'T' + hours + ':' + minutes;
                endTimeInput.value = endTimeString;
            } else {
                endTimeInput.value = '';
            }
        }

        // Tự động tính khi load trang
        window.addEventListener('DOMContentLoaded', function() {
            calculateEndTime();
        });

        // Lắng nghe sự kiện thay đổi
        document.getElementById('dStartTime').addEventListener('change', calculateEndTime);
        document.getElementById('dStartTime').addEventListener('input', calculateEndTime);
        document.getElementById('dDuration').addEventListener('input', calculateEndTime);
        document.getElementById('dDuration').addEventListener('change', calculateEndTime);
    </script>

    <script src="bootstrap.bundle.min.js" type="text/javascript"></script>
</body>
</html>