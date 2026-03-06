<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %> 
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Xác nhận xóa phim</title>
    <link href="bootstrap.min.css" rel="stylesheet" type="text/css"/>
</head>
<body>
<div class="container mt-3">
    <h2>Bạn có chắc muốn xóa phim:</h2>
    <h4 class="text-danger">${Detail.title}</h4>

    <form action="detail" method="post">
        <input type="hidden" name="action" value="delete">
        <input type="hidden" name="pId" value="${Detail.movieId}">
        
        <button type="submit" class="btn btn-danger mt-3">✅ Xóa ngay</button>
        <a href="detail?action=all" class="btn btn-secondary mt-3">❌ Hủy</a>
    </form>
</div>
<script src="bootstrap.bundle.min.js"></script>
</body>
</html>
