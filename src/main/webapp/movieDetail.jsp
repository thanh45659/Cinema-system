<%-- 
    Document   : movieDetail
    Created on : Oct 29, 2025, 11:12:51 PM
    Author     : DELL
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>${movie != null ? movie.title : 'Movie Detail'} | Cinema Booking</title>
        <link href="bootstrap.min.css" rel="stylesheet" type="text/css"/>

        <style>
            :root{
                --lavender:#FDABDD;
                --oxford:#374A5A;
                --text:#f8fafc;
            }
            body{
                min-height:100vh;
                background:
                    radial-gradient(800px 400px at 20% 0%, rgba(253,171,221,0.25), transparent 60%),
                    radial-gradient(700px 350px at 80% 0%, rgba(55,74,90,0.20), transparent 60%),
                    linear-gradient(135deg, var(--lavender), var(--oxford));
                color:var(--text);
            }

            /* HERO */
            .hero{
                position:relative;
                min-height:50vh;
                display:flex;
                align-items:flex-end;
                background-position:center;
                background-size:cover;
                background-repeat:no-repeat;
                border-radius:12px;
                overflow:hidden;
                box-shadow:0 12px 40px rgba(0,0,0,.35);
                margin-bottom:1rem !important;
            }
            .hero::before{
                content:"";
                position:absolute;
                inset:0;
                background:linear-gradient(180deg,rgba(0,0,0,.15) 0%,rgba(0,0,0,.75) 100%);
                backdrop-filter:blur(6px);
            }
            .hero-content{
                position:relative;
                z-index:2;
                padding:2rem;
            }

            /* Poster + info */
            .poster{
                width:100%;
                aspect-ratio:2/3;
                object-fit:cover;
                border-radius:10px;
                box-shadow:0 8px 24px rgba(0,0,0,.3);
            }
            .movie-box{
                background:rgba(255,255,255,0.1);
                border-radius:12px;
                padding:2rem;
                backdrop-filter:blur(12px);
                border:1px solid rgba(255,255,255,.15);
            }
            h1.title{
                font-weight:800;
                letter-spacing:.3px;
                color:#fff;
                text-shadow:0 2px 10px rgba(0,0,0,.5);
            }
            .badge{
                font-size:.9rem;
                padding:.5rem .75rem;
                border-radius:8px;
                font-weight:600;
                text-transform:capitalize;
            }
            .badge-time{
                background:#2563eb;
                color:#fff;
            }
            .badge-date{
                background:#38bdf8;
                color:#111;
            }
            .badge-status{
                background:var(--lavender);
                color:#111;
            }
            .btn-cta{
                background:var(--lavender);
                color:#111;
                font-weight:600;
                border:none;
                border-radius:10px;
                padding:.75rem 1.5rem;
                transition:.2s;
            }
            .btn-cta:hover{
                background:#fff;
                color:#000;
            }

            /* Back button */
            .back-btn{
                position:fixed;
                top:16px;
                left:16px;
                border-radius:999px;
                padding:.5rem 1.25rem;
                background:rgba(255,255,255,.2);
                color:#fff;
                text-decoration:none;
                backdrop-filter:blur(8px);
                z-index:1000;
            }
            .back-btn:hover{
                background:rgba(255,255,255,.35);
            }

            /* Sections */
            .section{
                margin-top:0 !important;
                padding:2rem;
                background:rgba(255,255,255,0.08);
                border-radius:12px;
                backdrop-filter:blur(12px);
            }
            #showtimes{
                margin-top:0 !important;
                margin-bottom:5rem;
                scroll-margin-top:80px;
            }
        </style>
    </head>
    <body>

        <a href="home" class="back-btn">← Back</a>

        <c:if test="${not empty movie}">
            <section class="hero" style="background-image:url('${movie.poster}');">
                <div class="container hero-content">
                    <div class="row g-4 align-items-center">
                        <div class="col-md-4">
                            <img src="${movie.poster}" class="poster" alt="${movie.title}">
                        </div>
                        <div class="col-md-8">
                            <div class="movie-box">
                                <h1 class="title mb-3">${movie.title}</h1>
                                <div class="mb-3 d-flex flex-wrap gap-2">
                                    <span class="badge badge-time">⏱ ${movie.duration} mins</span>
                                    <span class="badge badge-date">📅 <fmt:formatDate value="${movie.releaseDate}" pattern="dd/MM/yyyy"/></span>
                                    <span class="badge badge-status">${movie.status}</span>
                                </div>
                                <p class="lead" style="color:#f1f5f9;">${movie.description}</p>
                            </div>
                        </div>
                    </div>
                </div>
            </section>

            <!-- ===== SHOWTIMES ===== -->
            <section id="showtimes" class="section container">
                <h4 class="mb-3">Showtimes</h4>

                <c:choose>
                    <c:when test="${not empty showtimes}">
                        <div class="table-responsive">
                            <table class="table table-dark table-hover align-middle mb-0" style="--bs-table-bg:transparent;">
                                <thead>
                                    <tr>
                                        <th style="width:60px">#</th>
                                        <th>Room</th>
                                        <th>Start</th>
                                        <th>End</th>
                                        <th style="width:220px"></th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="st" items="${showtimes}" varStatus="i">
                                        <tr>
                                            <td>${i.index + 1}</td>
                                            <td>${st.roomId}</td>
                                            <!-- StartTime/EndTime là DATETIME nên format kèm giờ/phút -->
                                            <td><fmt:formatDate value="${st.startTime}" pattern="dd/MM/yyyy HH:mm"/></td>
                                            <td><fmt:formatDate value="${st.endTime}"   pattern="dd/MM/yyyy HH:mm"/></td>

                                            <td>
                                                <!-- Dùng khóa chính showtimeId để đặt vé -->
                                                <a href="selectSeat?RoomID=${st.roomId}&ShowtimeID=${st.showtimeId}&MovieID=${movie.movieId}" class="btn btn-cta btn-sm">
                                                    Select / Book
                                                </a>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <p class="text-muted mb-0">No showtimes available.</p>
                    </c:otherwise>
                </c:choose>
            </section>
        </c:if>
        <script src="bootstrap.bundle.min.js"></script>
    </body>
</html>
