<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Update Movie</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <div class="container mt-5">
        <h1>Update Movie</h1>
        
        <c:if test="${not empty error}">
            <div class="alert alert-danger">${error}</div>
        </c:if>
        
        <form action="detail?action=update" method="post">
            <div class="mb-3">
                <label class="form-label">Movie ID</label>
                <input type="number" class="form-control" name="dMovieId" value="${Detail.movieId}" readonly>
            </div>
            
            <div class="mb-3">
                <label class="form-label">Title</label>
                <input type="text" class="form-control" name="dTitle" value="${Detail.title}" required>
            </div>
            
            <div class="mb-3">
                <label class="form-label">Genre (Giữ Ctrl để chọn nhiều)</label>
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
            </div>
            
            <div class="mb-3">
                <label class="form-label">Description</label>
                <textarea class="form-control" name="dDescription" rows="3" required>${Detail.description}</textarea>
            </div>
            
            <div class="mb-3">
                <label class="form-label">Duration (minutes)</label>
                <input type="number" class="form-control" id="dDuration" name="dDuration" value="${Detail.duration}" required>
            </div>
            
            <div class="mb-3">
                <label class="form-label">Room</label>
                <select class="form-select" name="dRoomId" required>
                    <option value="">-- Chọn phòng chiếu --</option>
                    <c:forEach var="r" items="${listRoom}">
                        <option value="${r.roomId}" ${Detail.roomname == r.roomName ? 'selected' : ''}>
                            ${r.roomName}
                        </option>
                    </c:forEach>
                </select>
            </div>
            
            <div class="mb-3">
                <label class="form-label">Status</label>
                <select class="form-select" name="dStatus" required>
                    <option value="Active" ${Detail.status == 'Active' ? 'selected' : ''}>Active</option>
                    <option value="Inactive" ${Detail.status == 'Inactive' ? 'selected' : ''}>Inactive</option>
                    <option value="Coming Soon" ${Detail.status == 'Coming Soon' ? 'selected' : ''}>Coming Soon</option>
                </select>
            </div>
            
            <div class="mb-3">
                <label class="form-label">Start Time</label>
                <input 
                    type="datetime-local" 
                    class="form-control" 
                    id="dStartTime"
                    name="dStartTime" 
                    required
                    onkeydown="return false;"
                    value="<c:out value='${fn:substring(Detail.starttime, 0, 16)}'/>"
                >
            </div>
            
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
                    value="<c:out value='${fn:substring(Detail.endtime, 0, 16)}'/>"
                >
                <small class="form-text text-muted">
                    Thời gian kết thúc = Thời gian bắt đầu + Thời lượng phim
                </small>
            </div>
            
            <div class="mb-3">
                <label class="form-label">Poster URL</label>
                <input type="text" class="form-control" name="dPoster" value="${Detail.poster}" required>
            </div>
            
            <button type="submit" class="btn btn-primary">Update</button>
            <a href="moviemanage" class="btn btn-secondary">Cancel</a>
        </form>
    </div>

    <script>
        // Tự động tính EndTime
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
                
                const endTimeString = `${year}-${month}-${day}T${hours}:${minutes}`;
                endTimeInput.value = endTimeString;
            } else {
                endTimeInput.value = '';
            }
        }

        // Lắng nghe sự kiện
        document.getElementById('dStartTime').addEventListener('change', calculateEndTime);
        document.getElementById('dDuration').addEventListener('input', calculateEndTime);

        // Tính luôn khi load trang (cho trường hợp Update)
        window.addEventListener('load', calculateEndTime);
    </script>
</body>
</html>