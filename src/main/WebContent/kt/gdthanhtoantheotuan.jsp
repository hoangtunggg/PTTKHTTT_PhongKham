<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*,dao.*,model.*"%>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>Các kì thanh toán</title>
</head>
<body>
<%
    ThanhVien currentKT = (ThanhVien) session.getAttribute("ketoan");
    if(currentKT == null){
        response.sendRedirect("../gddangnhap.jsp?err=timeout");
        return;
    }

    TuanlamviecDAO tuanDAO = new TuanlamviecDAO();
    ArrayList<TuanLamViec> listTuan = null;
    
    String keyword = request.getParameter("keyword");
    
    if (keyword != null && !keyword.trim().isEmpty()) {
        listTuan = tuanDAO.searchTuanByTen(keyword.trim());
    } else {
        listTuan = tuanDAO.getAllTuan();
    }
%>

<div>
    <h2>Các kì thanh toán</h2>

    <%-- FORM TÌM KIẾM --%>
    <form action="../dotimkiem.jsp" method="get" class="search-form">
        <input type="text" name="keyword" class="search-input" 
               placeholder="Nhập tên tuần (vd: Tuần 45)..." 
               value="<%= (keyword != null) ? keyword : "" %>">
        <button type="submit" class="search-button">Tìm kiếm</button>
        <% if(keyword != null && !keyword.isEmpty()) { %>
            <a href="GDThanhtoantheotuan.jsp" style="margin-left: 5px; background-color: #6c757d; border-color: #6c757d; color: white;">Hủy</a>
        <% } %>
    </form>

    <table>
        <thead>
            <tr>
                <th>Thông tin kì thanh toán (Tuần - Thời gian)</th>
                <th>Chọn</th>
            </tr>
        </thead>
        <tbody>
            <% 
            if (listTuan == null || listTuan.isEmpty()) { 
            %>
                <tr>
                    <td colspan="2">
                        <% if (keyword != null && !keyword.isEmpty()) { %>
                            Không tìm thấy tuần nào phù hợp với từ khóa "<%= keyword %>".
                        <% } else { %>
                            Chưa có tuần làm việc nào được thiết lập.
                        <% } %>
                    </td>
                </tr>
            <% 
            } else {
                for (TuanLamViec tuan : listTuan) {
                    String tenTuan = tuan.getTen();
                    String ngayBatDau = (tuan.getNgayBatDau() != null) ? tuan.getNgayBatDau().toString() : "";
                    String ngayKetThuc = (tuan.getNgayKetThuc() != null) ? tuan.getNgayKetThuc().toString() : "";
                    
                    String thongTinTuan = String.format("%s (%s - %s)", tenTuan, ngayBatDau, ngayKetThuc);
            %>
                <tr>
                    <td style="text-align: left; padding-left: 20px;"><%= thongTinTuan %></td>
                    <td>
                        <a href="gdchitietthanhtoan.jsp?idTuan=<%= tuan.getId() %>">Chọn</a>
                    </td>
                </tr>
            <% 
                }
            } 
            %>
            
            <tr>
                <td colspan="2" style="padding: 15px;">
                    <a href="#" onclick="alert('Chức năng thêm tuần tự động đã được xử lý bởi hệ thống.'); return false;">+ Thêm kì thanh toán</a>
                </td>
            </tr>
        </tbody>
    </table>
    
    <a href="../dodangxuat.jsp" class="logout-btn">Đăng xuất</a>
</div>
</body>
</html>