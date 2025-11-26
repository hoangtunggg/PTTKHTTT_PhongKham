package dao;

import java.sql.CallableStatement;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import model.BacSi;
import model.CaDangKi;
import model.ChuyenKhoa;
import model.ThongTinLichLamBacSi;
import model.TuanLamViec;

public class ThongtinlichlambacsiDAO extends DAO {

    public ThongtinlichlambacsiDAO() {
        super();
    }

    public ArrayList<ThongTinLichLamBacSi> getDKiCuaBS(String maBacsi, int idTuanlamviec) {
        ArrayList<ThongTinLichLamBacSi> kq = null;
        String sql = "{call LayLichDKiCuaBS(?,?)}"; 
        
        try (CallableStatement cs = con.prepareCall(sql)) {
            
            cs.setString(1, maBacsi);
            cs.setInt(2, idTuanlamviec);
            
            try (ResultSet rs = cs.executeQuery()) {
                while (rs.next()) {
                    if (kq == null) kq = new ArrayList<ThongTinLichLamBacSi>();
                    
                    TuanLamViec tlv = new TuanLamViec();
                    tlv.setId(rs.getInt("idTuan"));
                    tlv.setTen(rs.getString("tenTuan"));
                    
                    CaDangKi cdk = new CaDangKi();
                    cdk.setId(rs.getInt("idCa"));
                    cdk.setNgayLamViec(rs.getString("ngayLamViec"));
                    cdk.setCaLamViec(rs.getString("caLamViec"));
                    cdk.setTuanLamViec(tlv);
                    
                    BacSi bs = new BacSi();
                    bs.setMaBS(rs.getString("maBS"));
                    
                    ThongTinLichLamBacSi ttDKBS = new ThongTinLichLamBacSi();
                    ttDKBS.setId(rs.getInt("idLichDki"));
                    ttDKBS.setNgayTao(rs.getDate("ngayTao"));
                    ttDKBS.setTrangThai(rs.getString("trangthai"));
                    ttDKBS.setCaDangKi(cdk);
                    ttDKBS.setBacSi(bs);
                    
                    kq.add(ttDKBS);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            kq = null;
        }
        return kq;
    }
    
    public boolean luuDangKyBacSi(ArrayList<ThongTinLichLamBacSi> listDKBS) {
        if ((listDKBS == null) || (listDKBS.size() == 0)) return false;
        boolean kq = false;
        String sqlKtraTTDKI = "SELECT id FROM tblThongTinLichLamBacSi WHERE tblCadangkid = ? AND tblBacsiid = ?";
        String sqlThemTTTDKI = "INSERT INTO tblThongTinLichLamBacSi(ngayTao, tblCadangkid, tblBacsiid, trangthai) VALUES(NOW(),?,?,'CHO_DUYET')";
        try {
            this.con.setAutoCommit(false);
            String maBacsi = listDKBS.get(0).getBacSi().getMaBS();
            for (ThongTinLichLamBacSi dk : listDKBS) {
                int caId = dk.getCaDangKi().getId();
                PreparedStatement psKtra = con.prepareStatement(sqlKtraTTDKI);
                psKtra.setInt(1, caId);
                psKtra.setString(2, maBacsi);
                ResultSet rs = psKtra.executeQuery();
                
                int existingDkId = 0;
                if (rs.next()) {
                    existingDkId = rs.getInt("id");
                }
                rs.close();

                if (existingDkId == 0) {
                    PreparedStatement psThemTTDKI = con.prepareStatement(sqlThemTTTDKI);
                    psThemTTDKI.setInt(1, caId);
                    psThemTTDKI.setString(2, maBacsi);
                    psThemTTDKI.executeUpdate();
                } 
            }
            
            this.con.commit(); 
            kq = true;
            
        } catch (Exception e) {
            try {
                this.con.rollback(); 
            } catch (Exception ee) {
                kq = false;
                ee.printStackTrace();
            }
            e.printStackTrace();
        } finally {
            try {
                this.con.setAutoCommit(true); 
            } catch (Exception e) {
                kq = false;
                e.printStackTrace();
            }
        }
        return kq;
    }
    
    public ArrayList<BacSi> getDSBacSiDaDuyet(int idCa) {
	    ArrayList<BacSi> listBacSi = new ArrayList<>();
	    String sql = "{call LayDSBacSiDaDuyetTheoCa(?)}"; 

	    try (CallableStatement cs = con.prepareCall(sql)) {
	        cs.setInt(1, idCa);
	        
	        try (ResultSet rs = cs.executeQuery()) {
	            while (rs.next()) {
	                BacSi bs = new BacSi();
	                
	                bs.setHoTen(rs.getString("HoTenBacSi")); 
	                bs.setSdt(rs.getString("sdt"));
	                bs.setMaBS(rs.getString("maBS"));
	                
	                ChuyenKhoa ck = new ChuyenKhoa();
	                ck.setTenKhoa(rs.getString("TenChuyenKhoa"));
	                bs.setChuyenKhoa(ck);
	                
	                listBacSi.add(bs);
	            }
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	        listBacSi = null;
	    }
	    return listBacSi;
	}
	

    public boolean luuLichChinhThuc(ArrayList<ThongTinLichLamBacSi> listLichDK, int idQuanLy) {
        if (listLichDK == null || listLichDK.isEmpty()) return false;
        
        boolean kq = false;
        
        // SQLs cần thiết
        // UPDATE: Cập nhật trạng thái và gán ID Quản lý cho bản ghi cũ
        final String SQL_UPDATE_TDKI = "UPDATE tblThongTinLichLamBacSi SET trangthai = 'DA_DUYET', tblQuanlyid = ? WHERE id = ?";
        
        // INSERT: Chèn bản ghi MỚI với trạng thái DA_DUYET và gán ID Quản lý
        final String SQL_INSERT_TDKI = "INSERT INTO tblThongTinLichLamBacSi(ngayTao, tblCadangkid, tblBacsiid, trangthai, tblQuanlyid) VALUES(NOW(), ?, ?, 'DA_DUYET', ?)";
        
        try {
            this.con.setAutoCommit(false);
            
            for (ThongTinLichLamBacSi dk : listLichDK) {
                int currentDkId = dk.getId();
                
                // Xử lý bản ghi KHÔNG có ID hợp lệ (Bản nháp mới)
                if (currentDkId == 0) {
                    // TRƯỜNG HỢP A: BẢN GHI MỚI (ID = 0) -> PHẢI INSERT
                    
                    try (PreparedStatement psInsertTDKI = con.prepareStatement(SQL_INSERT_TDKI)) {
                        psInsertTDKI.setInt(1, dk.getCaDangKi().getId()); 
                        psInsertTDKI.setString(2, dk.getBacSi().getMaBS());
                        psInsertTDKI.setInt(3, idQuanLy); // Gán ID Quản lý
                        psInsertTDKI.executeUpdate();
                    }
                } else {
                    // TRƯỜNG HỢP B: BẢN GHI CŨ (ID > 0) -> UPDATE TRẠNG THÁI VÀ GÁN QL
                    
                    try (PreparedStatement psUpdate = con.prepareStatement(SQL_UPDATE_TDKI)) {
                        psUpdate.setInt(1, idQuanLy); // Tham số 1: tblQuanlyid
                        psUpdate.setInt(2, currentDkId); // Tham số 2: ID bản ghi
                        psUpdate.executeUpdate();
                    }
                }
            }
            
            this.con.commit(); 
            kq = true;
            
        } catch (Exception e) {
            try {
                this.con.rollback(); 
            } catch (Exception ee) {
                kq = false;
                ee.printStackTrace();
            }
            e.printStackTrace(); 
        } finally {
            try {
                this.con.setAutoCommit(true); 
            } catch (Exception e) {
                kq = false;
                e.printStackTrace();
            }
        }
        return kq;
    }
}