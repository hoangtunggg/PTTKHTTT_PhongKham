<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*,dao.*,model.*"%>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>Thông tin lịch làm việc</title>
<style>
    table {
        width: 100%;
        border-collapse: collapse; 
        margin-top: 10px;
    }
    th, td {
        border: 1px solid #000;
        padding: 12px;
        text-align: center;
    }
</style>
</head>
<body>
<%
if(session.getAttribute("quanly") == null){
        response.sendRedirect("dangnhap.jsp?err=timeout");
        return;
    }

    String idCaParam = request.getParameter("idCa");
    if (idCaParam == null || idCaParam.isEmpty()) {
        response.sendRedirect("gdlichdukien.jsp?err=ca_missing"); 
        return;
    }
    int idCa = Integer.parseInt(idCaParam);
    
    ThongtinlichlambacsiDAO ttdkibsiDAO = new ThongtinlichlambacsiDAO(); 
    CadangkiDAO caDAO = new CadangkiDAO();

    CaDangKi caChiTiet = caDAO.getCaDangKiByID(idCa);
    
    ArrayList<BacSi> listBacSiDangKy = ttdkibsiDAO.getDSBacSiDaDuyet(idCa);

    String ngayLamViec = (caChiTiet != null) ? caChiTiet.getNgayLamViec() : "N/A";
    String caLamViecGio = (caChiTiet != null) ? caChiTiet.getCaLamViec() : "N/A";
    
    String gioLamViec = (caChiTiet != null) ? caChiTiet.getCaLamViec().replaceAll("[^0-9:-]", "") : "N/A";
%>

<div class="container">
    <h2>Thông tin lịch làm việc</h2>
    
    <div class="info-box">
        <p>Ngày làm việc: <strong><%= ngayLamViec %></strong></p>
        <p>Ca làm việc: <strong><%= gioLamViec %></strong></p>
    </div>

    <h3>Danh sách nhân sự đã đăng kí</h3>

    <table>
        <thead>
            <tr>
                <th>Họ tên</th>
                <th>Chuyên khoa</th>
                <th>SĐT</th>
            </tr>
        </thead>
        <tbody>
            <% 
            if (listBacSiDangKy == null || listBacSiDangKy.isEmpty()) { 
            %>
                <tr>
                    <td colspan="3" style="text-align: center;">Không có bác sĩ nào đăng ký ca này.</td>
                </tr>
            <% 
            } else {
                for (BacSi bs : listBacSiDangKy) {
                    String hoTen = (bs.getHoTen() != null) ? bs.getHoTen() : "Không rõ";
                    String sdt = (bs.getSdt() != null) ? bs.getSdt() : "N/A";
                    String chuyenKhoa = (bs.getChuyenKhoa() != null && bs.getChuyenKhoa().getTenKhoa() != null) 
                        ? bs.getChuyenKhoa().getTenKhoa() : "N/A";
            %>
                <tr>
                    <td><%= hoTen %></td>
                    <td><%= chuyenKhoa %></td>
                    <td><%= sdt %></td>
                </tr>
            <% 
                }
            } 
            %>
        </tbody>
    </table>

    <button onclick="history.back()" class="button-quaylai">Quay lại</button>
</div>
</body>
</html>