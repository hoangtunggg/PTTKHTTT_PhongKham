<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*,dao.*,model.*"%>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>Xử lý Lưu Lịch Chính Thức</title>
</head>
<body>
<%
ThanhVien currentQL = (ThanhVien)session.getAttribute("quanly");
    BacSi bsDangChon = (BacSi)session.getAttribute("bacsidangchon");
    
    ArrayList<ThongTinLichLamBacSi> listDKBS = 
        (ArrayList<ThongTinLichLamBacSi>)session.getAttribute("listDangKyBacSi");
    
    boolean success = false;
    String statusMessage = "";

    if (currentQL == null) {
        response.sendRedirect("../gddangnhap.jsp?err=timeout");
        return;
    }

    if (listDKBS == null || listDKBS.isEmpty()) {
        statusMessage = "Chưa có lịch làm việc nào để lưu. Vui lòng thêm lịch trước.";
    } else {
        
        ThongtinlichlambacsiDAO ttindkibsiDAO = new ThongtinlichlambacsiDAO(); 
        int idQuanLy = currentQL.getId();
        
        success = ttindkibsiDAO.luuLichChinhThuc(listDKBS, idQuanLy); 
        
        if (success) {
            session.removeAttribute("listDangKyBacSi");
            
            statusMessage = "Lưu Lịch Chính Thức thành công! Tất cả ca đã được DA_DUYET.";
        } else {
            statusMessage = "LỖI: Không thể lưu Lịch Chính Thức vào cơ sở dữ liệu. Vui lòng kiểm tra log.";
        }
    }
%>

    <div class="message <%= success ? "success" : "error" %>">
        <h3><%= statusMessage %></h3>
    </div>
    
    <a href="gdlichdukien.jsp" class="button-quaylai">Quay lại Lịch Dự Kiến</a>

</body>
</html>