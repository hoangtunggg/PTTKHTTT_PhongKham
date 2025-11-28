<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="model.*"%>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>Trang chủ quản lý</title>
</head>
<body>
<div class="container">
<%
ThanhVien ql = (ThanhVien) session.getAttribute("quanly");
if(ql == null){
	response.sendRedirect("../gddangnhap.jsp?err=timeout"); 
	return; 
}
%>
<h2>Trang chủ quản lý</h2>

<a href="gdlenlichlamviec.jsp">
	<button>Lên lịch làm việc</button>
</a>
<br>
<a href="../dodangxuat.jsp">
    <button class="logout-button">Đăng xuất</button>
</a>
</div>
</body>
</html>