<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Chi tiết phim</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
        <style>
            body {
                background-color: #f7f9fc;
            }
            #seat-map {
                display: inline-block;
                background: #fff;
                padding: 20px 25px;
                border-radius: 10px;
                box-shadow: 0 3px 8px rgba(0,0,0,0.1);
            }
            .seat {
                width: 42px;
                height: 42px;
                margin: 4px;
                font-size: 13px;
                font-weight: 600;
                border: none;
                border-radius: 6px;
                color: #fff;
                cursor: pointer;
                transition: 0.2s;
            }
            .seat:hover {
                transform: scale(1.08);
            }
            .seat.available {
                background-color: #28a745; /* Xanh - còn trống */
            }
            .seat.booked {
                background-color: #dc3545; /* Đỏ - đã đặt */
                cursor: not-allowed;
            }
            .screen {
                text-align: center;
                margin-bottom: 20px;
                padding: 10px;
                background: linear-gradient(to bottom, #ddd, #fff);
                font-weight: bold;
                border-radius: 5px;
                border: 2px solid #ccc;
                font-size: 18px;
            }
            .seat-row {
                display: flex;
                justify-content: center;
            }
            .legend {
                margin-top: 15px;
                display: flex;
                justify-content: center;
                gap: 25px;
            }
            .legend span {
                display: flex;
                align-items: center;
                gap: 6px;
            }
            .legend-box {
                width: 20px;
                height: 20px;
                border-radius: 4px;
            }
        </style>
    </head>
    <body>
        <div class="container mt-4">
            <nav class="navbar navbar-light bg-light px-3 mb-4">
                <a class="navbar-brand fw-bold" href="admin">Admin Panel</a>
                <div class="ms-auto">
                    <span class="text-muted me-3">Xin chào, ${sessionScope.user.username}</span>
                    <a class="text-dark text-decoration-none" href="logout">| Logout</a>
                </div>
            </nav>

            <h2 class="mb-4 text-danger">Chi tiết phim</h2>

            <c:if test="${empty Detail}">
                <div class="alert alert-danger">Không tìm thấy thông tin phim.</div>
            </c:if>

            <c:if test="${not empty Detail}">
                <div class="row mb-4">
                    <div class="col-md-3">
                        <img src="${Detail.poster}" class="img-fluid rounded shadow-sm" alt="Poster phim">
                    </div>
                    <div class="col-md-9">
                        <table class="table table-bordered table-striped">
                            <tr><th>ID phim</th><td>${Detail.movieId}</td></tr>
                            <tr><th>Tên phim</th><td>${Detail.title}</td></tr>
                            <tr><th>Thể loại</th><td>${Detail.genre}</td></tr>
                            <tr><th>Mô tả</th><td>${Detail.description}</td></tr>
                            <tr><th>Thời lượng</th><td>${Detail.duration} phút</td></tr>
                            <tr><th>Phòng chiếu</th><td>${Detail.roomname}</td></tr> 
                            <a href="detail?action=delete&id=${Detail.movieId}" class="btn btn-danger">Xóa</a>
                            <a href="detail?action=update&id=${Detail.movieId}" class="btn btn-danger">Update</a>

                            <tr><th>Trạng thái</th><td>${Detail.status}</td></tr>
                            <tr><th>Bắt đầu</th><td>${Detail.starttime}</td></tr>
                            <tr><th>Kết thúc</th><td>${Detail.endtime}</td></tr>
                            <tr><th>Số lượng ghế</th><td>${Detail.capacity}</td></tr>
                            <tr>
                                <th>Ghế đã đặt</th>
                                <td>
                                    ${Detail.seatsBooked} / ${Detail.capacity} ghế
                                    <span class="badge bg-${Detail.seatsBooked == Detail.capacity ? 'danger' : 'success'}">
                                        ${Detail.seatsBooked == Detail.capacity ? 'Đầy' : 'Còn chỗ'}
                                    </span>
                                </td>
                            </tr>
                        </table>
                    </div>
                </div>
            </div>


            <a href="moviemanage" class="btn btn-secondary">Quay về danh sách phim</a>
        </c:if>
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
