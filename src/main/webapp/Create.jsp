<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Thêm phim mới</title>
        <link href="bootstrap.min.css" rel="stylesheet" type="text/css"/>
        <style>
            .genre-select {
                height: 200px;
                border: 1px solid #ced4da;
                border-radius: 0.375rem;
                appearance: none;
                -webkit-appearance: none;
                -moz-appearance: none;
                background-color: white;
            }

            .genre-select option:checked {
                background-color: #0d6efd !important;
                color: white !important;
            }

            .genre-select option:hover {
                background-color: #cfe2ff;
            }
        </style>
    </head>
    <body>
        <div class="container mt-4">
            <h1 class="mb-4">Thêm phim mới</h1>

            <%-- ✅ Đặt thông báo lỗi Ở ĐÂY, trước form --%>
            <c:if test="${not empty error}">
                <div class="alert alert-danger alert-dismissible fade show" role="alert" style="white-space: pre-line;">
                    <strong>Lỗi!</strong><br/>
                    ${error}
                    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                </div>
            </c:if>

            <form action="detail" method="post">
                <input type="hidden" name="action" value="add">

                <!-- Title -->
                <div class="mb-3">
                    <label class="form-label">Title</label>
                    <input type="text" class="form-control" id="dTitle" name="dTitle" required>
                </div>

                <!-- Genre -->
                <div class="mb-3">
                    <label class="form-label">Genre</label>
                    <select class="form-select" id="dGenre" name="dGenre" multiple required size="6">
                        <option value="">-- Chọn thể loại --</option>
                        <c:forEach var="g" items="${listGenre}">
                            <option value="${g.genreId}">${g.genreName}</option>
                        </c:forEach>
                    </select>
                </div>

                <!-- Description -->
                <div class="mb-3">
                    <label class="form-label">Description</label>
                    <textarea class="form-control" id="dDescription" name="dDescription" rows="3" required></textarea>
                </div>

                <!-- Duration -->
                <div class="mb-3">
                    <label class="form-label">Duration (phút)</label>
                    <input type="number" class="form-control" id="dDuration" name="dDuration" min="1" required>
                </div>

                <!-- Room -->
                <div class="mb-3">
                    <label class="form-label">Room</label>
                    <select class="form-select" id="dRoomName" name="dRoomID" required>
                        <option value="">-- Chọn phòng chiếu --</option>
                        <c:forEach var="r" items="${listRoom}">
                            <option value="${r.roomId}">${r.roomName}</option>
                        </c:forEach>
                    </select>
                </div>

                <!-- Status -->
                <div class="mb-3">
                    <label class="form-label">Status</label>
                    <select class="form-select" id="dStatus" name="dStatus" required>
                        <option value="Đang chiếu">Đang chiếu</option>
                        <option value="Sắp chiếu">Sắp chiếu</option>
                        <option value="Ngừng chiếu">Ngừng chiếu</option>
                    </select>
                </div>

                <!-- Start Time -->
                <div class="mb-3">
                    <label class="form-label">Start Time</label>
                    <input 
                        type="datetime-local" 
                        class="form-control" 
                        id="dStartTime" 
                        name="dStartTime" 
                        required
                        onkeydown="return false;"
                    >
                </div>

                <!-- End Time - Tự động tính, readonly -->
                <div class="mb-3">
                    <label class="form-label">End Time (Tự động tính)</label>
                    <input 
                        type="datetime-local" 
                        class="form-control" 
                        id="dEndTime" 
                        name="dEndTime" 
                        required
                        readonly
                        style="background-color: #e9ecef;"
                    >
                    <small class="form-text text-muted">
                        Thời gian kết thúc = Thời gian bắt đầu + Thời lượng phim
                    </small>
                </div>

                <!-- Poster -->
                <div class="mb-3">
                    <label class="form-label">Poster URL</label>
                    <input type="text" class="form-control" id="dPoster" name="dPoster" required>
                </div>

                <button type="submit" class="btn btn-primary">Thêm phim</button>
                <a href="moviemanage" class="btn btn-secondary">Hủy</a>
            </form>
        </div>

        <%-- ✅ Script đặt CUỐI TRANG --%>
        <script>
            // Tự động tính EndTime khi thay đổi StartTime hoặc Duration
            function calculateEndTime() {
                const startTimeInput = document.getElementById('dStartTime');
                const durationInput = document.getElementById('dDuration');
                const endTimeInput = document.getElementById('dEndTime');

                const startTime = startTimeInput.value;
                const duration = parseInt(durationInput.value);

                // Nếu có đủ dữ liệu thì tính
                if (startTime && duration > 0) {
                    // Chuyển startTime thành Date object
                    const startDate = new Date(startTime);
                    
                    // Cộng thêm duration (phút)
                    startDate.setMinutes(startDate.getMinutes() + duration);
                    
                    // Format lại thành datetime-local string
                    const year = startDate.getFullYear();
                    const month = String(startDate.getMonth() + 1).padStart(2, '0');
                    const day = String(startDate.getDate()).padStart(2, '0');
                    const hours = String(startDate.getHours()).padStart(2, '0');
                    const minutes = String(startDate.getMinutes()).padStart(2, '0');
                    
                    // ✅ Dùng + thay vì template string
                    const endTimeString = year + '-' + month + '-' + day + 'T' + hours + ':' + minutes;
                    endTimeInput.value = endTimeString;
                } else {
                    endTimeInput.value = '';
                }
            }

            // Lắng nghe sự kiện thay đổi
            document.getElementById('dStartTime').addEventListener('change', calculateEndTime);
            document.getElementById('dStartTime').addEventListener('input', calculateEndTime);
            document.getElementById('dDuration').addEventListener('input', calculateEndTime);
            document.getElementById('dDuration').addEventListener('change', calculateEndTime);
        </script>

        <script src="bootstrap.bundle.min.js" type="text/javascript"></script>
    </body>
</html>