package dao;

import java.sql.CallableStatement;
import java.sql.ResultSet;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.util.ArrayList;
import java.util.Calendar;

import model.TuanLamViec;

public class TuanlamviecDAO extends DAO {

    public int getTuanhtai() {
        Calendar cal = Calendar.getInstance();
        Date currentDate = new Date(cal.getTimeInMillis());
        
        int idTuan = -1;
        String sql = "{call LayIdTuanHienTai(?)}"; 
        
        try{
        	CallableStatement cs = con.prepareCall(sql);
            cs.setDate(1, currentDate);
            ResultSet rs = cs.executeQuery();
            if (rs.next()) {
              idTuan = rs.getInt("id"); 
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return idTuan;
    }
    
    public TuanLamViec getTuanById(int idTuan) {
        TuanLamViec tlv = null;
        String sql = "{call LayChiTietTuan(?)}"; 
        try{
        	CallableStatement cs = con.prepareCall(sql);
            cs.setInt(1, idTuan);
        	ResultSet rs = cs.executeQuery();
        	if (rs.next()) {
                tlv = new TuanLamViec();
                tlv.setId(rs.getInt("id"));
                tlv.setTen(rs.getString("ten"));
                tlv.setNgayBatDau(rs.getDate("ngayBatDau"));
                tlv.setNgayKetThuc(rs.getDate("ngayKetThuc"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return tlv;
    }
    
    public ArrayList<TuanLamViec> getAllTuan() {
        ArrayList<TuanLamViec> listTuan = new ArrayList<>();
        String sql = "SELECT * FROM tblTuanLamViec ORDER BY ngayBatDau ASC";
        
        try {
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                TuanLamViec tuan = new TuanLamViec();

                tuan.setId(rs.getInt("id"));
                tuan.setTen(rs.getString("ten"));
                tuan.setNgayBatDau(rs.getDate("ngayBatDau"));
                tuan.setNgayKetThuc(rs.getDate("ngayKetThuc"));
                
                listTuan.add(tuan);
            }
            
            rs.close();
            ps.close();
            
        } catch (Exception e) {
            e.printStackTrace();
            listTuan = null; 
        }
        
        return listTuan;
    }


    public ArrayList<TuanLamViec> searchTuanByTen(String keyword) {
        ArrayList<TuanLamViec> listTuan = new ArrayList<>();
        String sql = "SELECT * FROM tblTuanLamViec WHERE ten LIKE ? ORDER BY ngayBatDau ASC";
        
        try {
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, "%" + keyword + "%"); 
            
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                TuanLamViec tuan = new TuanLamViec();
                tuan.setId(rs.getInt("id"));
                tuan.setTen(rs.getString("ten"));
                tuan.setNgayBatDau(rs.getDate("ngayBatDau"));
                tuan.setNgayKetThuc(rs.getDate("ngayKetThuc"));
                
                listTuan.add(tuan);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return listTuan;
    }}