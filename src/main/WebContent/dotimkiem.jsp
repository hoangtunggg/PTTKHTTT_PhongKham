
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.net.URLEncoder, model.*"%>
<%
    String keyword = request.getParameter("keyword");

    String targetPage = "";
    

    if (session.getAttribute("ketoan") != null) {
        // Nếu là Kế toán -> Quay lại trang thanh toán tuần
        targetPage = "kt\\gdthanhtoantheotuan.jsp"; // Lưu ý đường dẫn tương đối
    } 
    // Kiểm tra QUẢN LÝ
    else if (session.getAttribute("quanly") != null) {
        // Nếu là Quản lý -> Quay lại trang chọn bác sĩ
        targetPage = "ql\\gdlenlichlamviec.jsp"; 
    } 
    else {
        // Không có quyền -> Về đăng nhập
        response.sendRedirect("../gddangnhap.jsp?err=timeout");
        return;
    }

    // 3. Xử lý Redirect kèm tham số
    if (keyword != null && !keyword.trim().isEmpty()) {
        String encodedKeyword = URLEncoder.encode(keyword.trim(), "UTF-8");
        response.sendRedirect(targetPage + "?keyword=" + encodedKeyword);
    } else {
        // Nếu không có từ khóa, quay lại trang gốc (hiển thị tất cả)
        response.sendRedirect(targetPage);
    }
%>