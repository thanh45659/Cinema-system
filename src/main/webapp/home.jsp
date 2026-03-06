<%-- 
    Document   : index
    Created on : Oct 29, 2025, 9:00:40 PM
    Author     : DELL
--%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Trang chủ | Cinema Booking</title>
        <link href="bootstrap.min.css" rel="stylesheet" type="text/css"/>
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css">

        <style>
            /* ===== THEME ===== */
            :root{
                --bg1:#0f172a;
                --bg2:#1f2937;
                --card:#ffffff;
                --primary:#2563eb;
            }
            body{
                min-height:100vh;
                background: radial-gradient(1200px 600px at 20% 0%, rgba(37,99,235,.18), transparent 60%),
                    radial-gradient(1000px 600px at 80% 0%, rgba(14,165,233,.15), transparent 60%),
                    linear-gradient(180deg, var(--bg1), var(--bg2));
                color:#111827;
            }
            .container{
                max-width:1280px;
            }

            /* ===== TITLE ===== */
            .page-title {
                position: relative;
                font-size: 3.5rem;
                font-weight: 900;
                text-align: center;
                letter-spacing: 1px;
                line-height: 1.1;
                padding: .3em 0 .3em;
                overflow: visible;
                background: linear-gradient(90deg, #fff, #ffe0f0, #ffd3ec, #fff);
                -webkit-background-clip: text;
                -webkit-text-fill-color: transparent;
                text-shadow:
                    -1px -1px 1px rgba(255,255,255,.85),
                    1px 1px 3px rgba(180,120,160,.35),
                    0 0 10px rgba(255,200,230,.22);
            }

            /* ✨ Hai ngôi sao gần chữ, cao hơn một chút */
            .page-title::before,
            .page-title::after {
                content: "✨";
                position: absolute;
                top: 35%;
                font-size: 1.4em;
                opacity: .85;
                pointer-events: none;
                filter: drop-shadow(0 0 6px rgba(255,190,220,.65));
                animation-timing-function: ease-in-out;
            }

            .page-title::before {
                left: -1.2em;
                animation: starLeft 4s ease-in-out infinite;
            }
            .page-title::after {
                right: -1.2em;
                animation: starRight 4s ease-in-out infinite;
            }

            @keyframes starLeft {
                0%   {
                    transform: translateX(0) scale(.9);
                    opacity: 0;
                }
                20%  {
                    opacity: .9;
                }
                50%  {
                    transform: translateX(1.8em) scale(1);
                    opacity: .95;
                }
                80%  {
                    opacity: .8;
                }
                100% {
                    transform: translateX(2.2em) scale(.95);
                    opacity: 0;
                }
            }
            @keyframes starRight {
                0%   {
                    transform: translateX(0) scale(.9);
                    opacity: 0;
                }
                20%  {
                    opacity: .9;
                }
                50%  {
                    transform: translateX(-1.8em) scale(1);
                    opacity: .95;
                }
                80%  {
                    opacity: .8;
                }
                100% {
                    transform: translateX(-2.2em) scale(.95);
                    opacity: 0;
                }
            }



            /* ===== SEARCH BAR ===== */
            .search-wrap{
                max-width:720px;
                margin: 0 auto 1.25rem;
                position:relative;
            }
            .search-wrap .input-group .form-control{
                border-top-left-radius:999px;
                border-bottom-left-radius:999px;
            }
            .search-wrap .btn{
                border-top-right-radius:999px;
                border-bottom-right-radius:999px;
                padding-inline:1.25rem;
            }
            .search-icon{
                position:absolute;
                left:14px;
                top:50%;
                transform:translateY(-50%);
                opacity:.6;
                pointer-events:none;
            }
            .search-input{
                padding-left:38px;
            }

            /* ===== CARD ===== */
            .movie-card{
                border-radius:14px;
                overflow:hidden;
                backdrop-filter:saturate(140%) blur(2px);
            }
            .movie-card .card{
                background: linear-gradient(180deg, rgba(255,255,255,.94), rgba(255,255,255,.86));
                border: 1px solid rgba(255,255,255,.4);
                box-shadow: 0 12px 24px rgba(0,0,0,.18);
                transition: transform .18s ease, box-shadow .18s ease;
            }
            .movie-card .card:hover{
                transform: translateY(-4px);
                box-shadow: 0 18px 32px rgba(0,0,0,.28);
            }

            .poster{
                width:100%;
                height: 290px;
                object-fit: cover;
                display:block;
            }

            .line-clamp-2{
                display:-webkit-box;
                -webkit-box-orient:vertical;
                -webkit-line-clamp:2;
                overflow:hidden;
            }

            .btn-outline-primary{
                border-color: var(--primary);
                color: var(--primary);
            }
            .btn-outline-primary:hover{
                background: var(--primary);
                color:#fff;
            }

            /* ==== RAIL NGANG + NÚT MŨI TÊN ==== */
            .movie-rail {
                position: relative;
            }
            .movie-rail-track{
                display:flex;
                gap:1rem;
                overflow-x:auto;
                scroll-behavior:smooth;
                scroll-snap-type:x mandatory;
                padding:.25rem 2.5rem;
            }
            .movie-rail-track::-webkit-scrollbar{
                height:8px;
            }
            .movie-rail-track::-webkit-scrollbar-thumb{
                background:#cbd5e1;
                border-radius:10px;
            }

            .movie-rail-item{
                flex:0 0 auto;
                width:240px;
                scroll-snap-align:start;
            }

            .rail-arrow{
                position:absolute;
                top:45%;
                transform:translateY(-50%);
                width:40px;
                height:40px;
                border:none;
                border-radius:50%;
                background:rgba(255,255,255,.92);
                box-shadow:0 6px 16px rgba(0,0,0,.25);
                display:grid;
                place-items:center;
                cursor:pointer;
                z-index:3;
            }
            .rail-left{
                left:6px;
            }
            .rail-right{
                right:6px;
            }
            .rail-arrow:hover{
                background:#fff;
            }
            .rail-arrow:disabled{
                opacity:.45;
                cursor:default;
            }
            /* === TO CARD LÊN ĐỂ DỄ KÉO (5 PHIM) === */
            .movie-rail-track{
                gap:1.25rem;
                padding:.25rem 56px;
            } /* rộng khe & chừa chỗ nút */
            .movie-rail-item{
                width:340px;
            }                        /* card to lên */
            .poster{
                height:420px;
            }                                /* poster cao hơn, vẫn object-fit:cover */

            .movie-card .card:hover .poster{
                filter: brightness(1.02) contrast(1.02);
            }

            /* Responsive: tất cả poster nhỏ lại xíu, vừa khung đẹp mắt */
            @media (max-width: 2600px){
                .movie-rail-item{
                    width:420px;    /* từ 480 → 420 */
                }
                .poster{
                    height:630px;   /* từ 720 → 630 */
                }
            }

            @media (max-width: 2000px){
                .movie-rail-item{
                    width:380px;
                }
                .poster{
                    height:570px;
                }
            }

            @media (max-width: 1600px){
                .movie-rail-item{
                    width:340px;
                }
                .poster{
                    height:510px;
                }
            }

            @media (max-width: 1400px){
                .movie-rail-item{
                    width:300px;
                }
                .poster{
                    height:450px;
                }
            }

            @media (max-width: 1200px){
                .movie-rail-item{
                    width:270px;
                }
                .poster{
                    height:400px;
                }
            }

            @media (max-width: 992px){
                .movie-rail-item{
                    width:240px;
                }
                .poster{
                    height:360px;
                }
            }

            @media (max-width: 768px){
                .movie-rail-item{
                    width:210px;
                }
                .poster{
                    height:320px;
                }
            }




            /* Ẩn thanh cuộn ngang */
            .movie-rail-track {
                scrollbar-width: none; /* Firefox */
            }
            .movie-rail-track::-webkit-scrollbar {
                display: none; /* Chrome, Safari, Edge */
            }


            /* === Overlay hiện khi hover poster === */
            .movie-card{
                position: relative;
            }  /* cần để overlay bám đúng */
            .movie-overlay{
                position:absolute;
                inset:0;
                background: rgba(0,0,0,.76);
                opacity:0;
                visibility:hidden;
                transition: all .25s ease;
                display:flex;
                flex-direction:column;
                justify-content:center;
                align-items:flex-start;
                padding:24px;
            }
            .movie-card:hover .movie-overlay{
                opacity:1;
                visibility:visible;
            }

            .movie-overlay h5{
                color:#fff;
                margin-bottom:10px;
                text-shadow:0 2px 8px rgba(0,0,0,.5);
            }
            .movie-overlay ul{
                list-style:none;
                padding:0;
                margin:0 0 14px 0;
            }
            .movie-overlay li{
                color:#e5e7eb;
                margin:4px 0;
                font-size:0.95rem;
            }

            /* === Overlay hiện khi hover poster === */
            .movie-card{
                position: relative;
            }  /* cần để overlay bám đúng */
            .movie-overlay{
                position:absolute;
                inset:0;
                background: rgba(0,0,0,.76);
                opacity:0;
                visibility:hidden;
                transition: all .25s ease;
                display:flex;
                flex-direction:column;
                justify-content:center;
                align-items:flex-start;
                padding:24px;
            }
            .movie-card:hover .movie-overlay{
                opacity:1;
                visibility:visible;
            }

            .movie-overlay h5{
                color:#fff;
                margin-bottom:10px;
                text-shadow:0 2px 8px rgba(0,0,0,.5);
            }
            .movie-overlay ul{
                list-style:none;
                padding:0;
                margin:0 0 14px 0;
            }
            .movie-overlay li{
                color:#e5e7eb;
                margin:4px 0;
                font-size:0.95rem;
            }

            /* === Badge góc trái trên poster === */
            .movie-badges{
                position:absolute;
                top:8px;
                left:8px;
                z-index:10;
                display:flex;
                gap:6px;
            }
            .badge-chip{
                font-size:12px;
                font-weight:700;
                line-height:1;
                padding:6px 8px;
                border-radius:6px;
                color:#111;
                box-shadow:0 2px 6px rgba(0,0,0,.28);
            }
            .badge-imdb{
                background:linear-gradient(90deg,#facc15,#fbbf24);
            }
            .badge-age{
                background:#ef4444;
                color:#fff;
            }
            .badge-type{
                background:#2563eb;
                color:#fff;
            }

            /* ===== OVERRIDE: Lavender Rose → Oxford Blue (không đụng code cũ) ===== */
            :root{
                /* ghi đè biến để nút/viền ăn theo palette mới */
                --bg1:#FDABDD;   /* Lavender Rose */
                --bg2:#374A5A;   /* Oxford Blue  */
                --primary:#FDABDD;
            }

            /* dùng selector mạnh hơn để thắng rule body cũ */
            html body{
                min-height:100vh;
                background: linear-gradient(135deg, var(--bg1), var(--bg2));
                color:#f8fafc; /* chữ sáng cho dễ đọc trên nền đậm */
            }

            /* (tùy chọn) phủ ánh sáng nhẹ cho nền lung linh hơn */
            @media (min-width:0){
                html body{
                    background:
                        radial-gradient(800px 400px at 20% 0%, rgba(253,171,221,0.25), transparent 60%),
                        radial-gradient(700px 350px at 80% 0%, rgba(55,74,90,0.20), transparent 60%),
                        linear-gradient(135deg, var(--bg1), var(--bg2));
                }
            }

            /* ===== Fix poster trong kết quả tìm kiếm ===== */
            .search-result-poster {
                width: 100%;
                height: 420px;              /* cùng chiều cao với card phim */
                object-fit: cover;          /* crop ảnh cho đều */
                border-radius: 10px 10px 0 0;
            }


            /* === Style cho poster trong kết quả tìm kiếm === */
            .search-result-poster {
                width: 100%;
                height: 420px;             /* Chiều cao cố định – bằng card phim */
                object-fit: cover;         /* Cắt vừa khung, không méo hình */
                border-radius: 12px 12px 0 0;
                box-shadow: 0 6px 16px rgba(0,0,0,0.25);
                transition: transform 0.25s ease, box-shadow 0.25s ease;
            }

            .search-result-poster:hover {
                transform: scale(1.03);
                box-shadow: 0 12px 24px rgba(0,0,0,0.35);
            }
            .search-results {
                display: flex;
                flex-wrap: wrap;
                justify-content: center; /* căn giữa ngang */
                gap: 1.5rem;              /* khoảng cách giữa các card */
            }

            .search-results .card {
                width: 260px;             /* cố định độ rộng để đều nhau */
            }

            /* === Navbar Custom (English version) === */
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


        </style>
    </head>

    <body>
        <!-- === NAVBAR: Home + Dashboard (Admin only) + Logout === -->
        <nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow-sm mb-4">
            <div class="container">
                <a class="navbar-brand fw-bold" href="home">🎬 CinemaBooking</a>

                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarMain">
                    <span class="navbar-toggler-icon"></span>
                </button>

                <div class="collapse navbar-collapse" id="navbarMain">
                    <ul class="navbar-nav ms-auto">
                        <c:choose>
                            <c:when test="${not empty sessionScope.username}">
                                <!-- Logged in: Home -->
                                <li class="nav-item">
                                    <a class="nav-link active" href="home">Home</a>
                                </li>

                                <!-- Dashboard - CHỈ HIỆN KHI ROLE = ADMIN -->
                                <c:if test="${sessionScope.role eq 'admin'}">
                                    <li class="nav-item">
                                        <a class="nav-link" href="admin">
                                            <i class="bi bi-speedometer2"></i> Dashboard
                                        </a>
                                    </li>
                                </c:if>

                                <!-- Username (Profile) -->
                                <li class="nav-item">
                                    <a class="nav-link" href="profile?userId=${sessionScope.userId}">
                                        <i class="bi bi-person-circle"></i> ${sessionScope.username}
                                    </a>
                                </li>

                                <!-- Logout -->
                                <li class="nav-item">
                                    <a class="nav-link" href="logout">
                                        <i class="bi bi-box-arrow-right"></i> Logout
                                    </a>
                                </li>
                            </c:when>
                            <c:otherwise>
                                <!-- Not logged in: Home, Login, Register -->
                                <li class="nav-item">
                                    <a class="nav-link active" href="home">Home</a>
                                </li>
                                <li class="nav-item">
                                    <a class="nav-link" href="login">
                                        <i class="bi bi-box-arrow-in-right"></i> Login
                                    </a>
                                </li>
                                <li class="nav-item">
                                    <a class="nav-link" href="register">
                                        <i class="bi bi-person-plus"></i> Register
                                    </a>
                                </li>
                            </c:otherwise>
                        </c:choose>
                    </ul>
                </div>
            </div>
        </nav>
        <!-- === /NAVBAR === -->



        <div class="container py-4">
            <h1 class="text-center mb-3 page-title">🎬 Movie List</h1>




            <!-- Search -->
            <form action="home" method="get" class="search-wrap">
                <svg class="search-icon" width="18" height="18" viewBox="0 0 24 24" fill="none">
                <path d="M21 21l-4.35-4.35M10.5 18a7.5 7.5 0 1 1 0-15 7.5 7.5 0 0 1 0 15Z"
                      stroke="currentColor" stroke-width="2" stroke-linecap="round"/>
                </svg>
                <div class="input-group input-group-lg">
                    <input type="text" name="q" class="form-control search-input"
                           placeholder="Search for movies by first letter...." value="${param.q}">
                    <button class="btn btn-primary" type="submit">Tìm</button>
                </div>
            </form>

            <!-- ======= Nếu người dùng đang tìm kiếm ======= -->
            <c:set var="isSearching" value="${not empty fn:trim(param.q)}"/>
            <c:if test="${isSearching}">
                <h3 class="text-light text-center mt-5 mb-3">
                    🔍 Movie search results
                </h3>

                <div class="row">
                    <c:forEach items="${movieList}" var="m">
                        <div class="col-md-3 mb-4">
                            <div class="card h-100 movie-card">
                                <img src="${m.poster}" class="search-result-poster" alt="${m.title}">
                                <div class="card-body d-flex flex-column">
                                    <h6 class="card-title mb-2">${m.title}</h6>
                                    <p class="card-text text-muted small mb-3 line-clamp-2">${m.description}</p>
                                    <a href="movie?movieId=${m.movieId}" class="btn btn-outline-primary btn-sm mt-auto">View Details</a>
                                </div>
                            </div>
                        </div>
                    </c:forEach>

                    <c:if test="${empty movieList}">
                        <div class="col-12">
                            <div class="alert alert-warning text-center">
                                No matching movies were found.                            </div>
                        </div>
                    </c:if>
                </div>
            </c:if>

            <c:if test="${not isSearching}">
                <!-- ===== PHIM ĐANG CHIẾU ===== -->
                <h3 class="text-light mt-5 mb-3 text-center">🎞 Movies Showing</h3>
                <div class="movie-rail mb-3">
                    <button class="rail-arrow rail-left" id="btnLeft1" type="button" aria-label="Prev">&#10094;</button>
                    <button class="rail-arrow rail-right" id="btnRight1" type="button" aria-label="Next">&#10095;</button>

                    <div id="railNow" class="movie-rail-track">
                        <c:forEach items="${movieList}" var="m">
                            <c:if test="${m.status eq 'Now Showing'}">
                                <div class="movie-rail-item">
                                    <div class="card h-100 movie-card">
                                        <img src="${m.poster}" class="poster" alt="${m.title}">
                                        <div class="card-body d-flex flex-column">
                                            <h6 class="card-title mb-2 line-clamp-2">${m.title}</h6>
                                            <p class="card-text text-muted small mb-3 line-clamp-2">${m.description}</p>
                                            <a href="movie?movieId=${m.movieId}" class="btn btn-outline-primary btn-sm mt-auto">View Details</a>
                                        </div>
                                    </div>
                                </div>
                            </c:if>
                        </c:forEach>
                    </div>
                </div>

                <!-- ===== PHIM SẮP CHIẾU ===== -->
                <h3 class="text-light mt-5 mb-3 text-center">🍿 Upcoming Movies</h3>
                <div class="movie-rail mb-3">
                    <button class="rail-arrow rail-left" id="btnLeft2" type="button" aria-label="Prev">&#10094;</button>
                    <button class="rail-arrow rail-right" id="btnRight2" type="button" aria-label="Next">&#10095;</button>

                    <div id="railComing" class="movie-rail-track">
                        <c:forEach items="${movieList}" var="m">
                            <c:if test="${m.status eq 'Coming Soon'}">
                                <div class="movie-rail-item">
                                    <div class="card h-100 movie-card">
                                        <img src="${m.poster}" class="poster" alt="${m.title}">
                                        <div class="card-body d-flex flex-column">
                                            <h6 class="card-title mb-2 line-clamp-2">${m.title}</h6>
                                            <p class="card-text text-muted small mb-3 line-clamp-2">${m.description}</p>
                                            <a href="movie?movieId=${m.movieId}" class="btn btn-outline-primary btn-sm mt-auto">View Details</a>
                                        </div>
                                    </div>
                                </div>
                            </c:if>
                        </c:forEach>
                    </div>
                </div>

                <!-- JS cho rail: ĐẶT BÊN TRONG khối not isSearching để khỏi lỗi khi search -->
                <script>
                    function setupRail(railId, leftId, rightId) {
                        const rail = document.getElementById(railId);
                        const left = document.getElementById(leftId);
                        const right = document.getElementById(rightId);
                        if (!rail || !left || !right)
                            return; // tránh lỗi khi phần tử không tồn tại

                        function update() {
                            left.disabled = rail.scrollLeft <= 0;
                            right.disabled = Math.ceil(rail.scrollLeft + rail.clientWidth) >= rail.scrollWidth;
                        }
                        function snap() {
                            return Math.floor(rail.clientWidth * 0.9);
                        }
                        left.addEventListener('click', () => rail.scrollBy({left: -snap(), behavior: 'smooth'}));
                        right.addEventListener('click', () => rail.scrollBy({left: snap(), behavior: 'smooth'}));
                        rail.addEventListener('scroll', update);
                        window.addEventListener('resize', update);
                        update();
                    }
                    setupRail('railNow', 'btnLeft1', 'btnRight1');
                    setupRail('railComing', 'btnLeft2', 'btnRight2');
                </script>
            </c:if>

            <script src="bootstrap.bundle.min.js"></script>
            
<jsp:include page="aiChatWidget.jsp" />
    </body>
</html>