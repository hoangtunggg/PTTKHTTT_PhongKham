
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.net.URLEncoder, model.*"%>
<%
    String keyword = request.getParameter("keyword");

    String targetPage = "";
    

    if (session.getAttribute("ketoan") != null) {
        targetPage = "kt\\gdthanhtoantheotuan.jsp";
    } 
    else if (session.getAttribute("quanly") != null) {
        targetPage = "ql\\gdlenlichlamviec.jsp"; 
    } 
    else {
        response.sendRedirect("../gddangnhap.jsp?err=timeout");
        return;
    }

    if (keyword != null && !keyword.trim().isEmpty()) {
        String encodedKeyword = URLEncoder.encode(keyword.trim(), "UTF-8");
        response.sendRedirect(targetPage + "?keyword=" + encodedKeyword);
    } else {
        response.sendRedirect(targetPage);
    }
%>