package dao;
import modal.DBConnection;
import modal.DonThu;
import java.sql.*;
import java.util.ArrayList;

public class DonThuDAO {
public boolean themDonThu(DonThu don) {
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "INSERT INTO don_thu (id_nguoi_dung, id_thu, ten_nguoi_nhan, dia_chi_nhan, loai, cach_gui, trang_thai, id_nhan_vien, tieu_de, noi_dung, id_trang_tri, id_chu_de, ngay_cap_nhat) " +
                         "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, NULL)";
            PreparedStatement ps = conn.prepareStatement(sql);
           
       
            ps.setInt(1, don.getIdNguoiDung());
            if (don.getIdThu() != null) {
                ps.setInt(2, don.getIdThu());
            } else {
                ps.setNull(2, Types.INTEGER);
            }
            ps.setString(3, don.getTenNguoiNhan());
            ps.setString(4, don.getDiaChiNhan());
            ps.setString(5, don.getLoai());
            ps.setString(6, don.getCachGui());
            ps.setString(7, don.getTrangThai());
            if (don.getIdNhanVien() != null) {
                ps.setInt(8, don.getIdNhanVien());
            } else {
                ps.setNull(8, Types.INTEGER);
            }
            ps.setString(9, don.getTieuDe());
            ps.setString(10, don.getNoiDung());
            ps.setInt(11, don.getIdTrangTri());
            if (don.getIdChuDe() != null) {
                ps.setInt(12, don.getIdChuDe());
            } else {
                ps.setNull(12, Types.INTEGER);
            }
       
            int rowsAffected = ps.executeUpdate();
            boolean ok = rowsAffected > 0;
            return ok;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    public ArrayList<DonThu> layDonThuCuaUser(int idUser) {
        ArrayList<DonThu> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT * FROM don_thu WHERE id_nguoi_dung = ? ORDER BY ngay_tao DESC";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, idUser);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                DonThu d = new DonThu();
                d.setIdDon(rs.getInt("id_don"));
                d.setIdNguoiDung(rs.getInt("id_nguoi_dung"));
                d.setIdThu(rs.getInt("id_thu"));
                d.setTenNguoiNhan(rs.getString("ten_nguoi_nhan"));
                d.setDiaChiNhan(rs.getString("dia_chi_nhan"));
                d.setLoai(rs.getString("loai"));
                d.setCachGui(rs.getString("cach_gui"));
                d.setTrangThai(rs.getString("trang_thai"));
                d.setIdNhanVien(rs.getInt("id_nhan_vien"));
                d.setNgayTao(rs.getTimestamp("ngay_tao"));
                d.setNgayCapNhat(rs.getTimestamp("ngay_cap_nhat"));
                d.setTieuDe(rs.getString("tieu_de"));
                d.setNoiDung(rs.getString("noi_dung"));
                d.setIdTrangTri(rs.getInt("id_trang_tri"));
                d.setIdChuDe( rs.getInt("id_chu_de"));
                list.add(d);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
    public DonThu layDonThuTheoId(int idDon) {
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT * FROM don_thu WHERE id_don = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, idDon);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                DonThu d = new DonThu();
                d.setIdDon(rs.getInt("id_don"));
                d.setIdNguoiDung(rs.getInt("id_nguoi_dung"));
                d.setIdThu(rs.getObject("id_thu") != null ? rs.getInt("id_thu") : null);
                d.setTenNguoiNhan(rs.getString("ten_nguoi_nhan"));
                d.setDiaChiNhan(rs.getString("dia_chi_nhan"));
                d.setLoai(rs.getString("loai"));
                d.setCachGui(rs.getString("cach_gui"));
                d.setTrangThai(rs.getString("trang_thai"));
                d.setIdNhanVien(rs.getObject("id_nhan_vien") != null ? rs.getInt("id_nhan_vien") : null);
                d.setNgayTao(rs.getTimestamp("ngay_tao"));
                d.setNgayCapNhat(rs.getTimestamp("ngay_cap_nhat"));
                d.setTieuDe(rs.getString("tieu_de"));
                d.setNoiDung(rs.getString("noi_dung"));
                d.setIdTrangTri(rs.getInt("id_trang_tri"));
                d.setIdChuDe(rs.getObject("id_chu_de") != null ? rs.getInt("id_chu_de") : null);
                return d;
            } else {
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }
    public boolean capNhatDonThu(DonThu don) {
        try (Connection conn = DBConnection.getConnection()) {
          
            String sql = "UPDATE don_thu SET trang_thai = ?, id_nhan_vien = ?, ngay_cap_nhat = GETDATE() WHERE id_don = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, don.getTrangThai());
            if (don.getIdNhanVien() != null) {
                ps.setInt(2, don.getIdNhanVien());
            } else {
                ps.setNull(2, Types.INTEGER);
            }
            ps.setInt(3, don.getIdDon());
           
            int rowsAffected = ps.executeUpdate();
            boolean ok = rowsAffected > 0;
            return ok;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    public ArrayList<DonThu> layDonThuChoDuyet() {
        ArrayList<DonThu> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT * FROM don_thu WHERE trang_thai = 'dang_xu_ly' ORDER BY ngay_tao DESC";
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                DonThu d = new DonThu();
                d.setIdDon(rs.getInt("id_don"));
                d.setIdNguoiDung(rs.getInt("id_nguoi_dung"));
                d.setIdThu(rs.getObject("id_thu") != null ? rs.getInt("id_thu") : null);
                d.setTenNguoiNhan(rs.getString("ten_nguoi_nhan"));
                d.setDiaChiNhan(rs.getString("dia_chi_nhan"));
                d.setLoai(rs.getString("loai"));
                d.setCachGui(rs.getString("cach_gui"));
                d.setTrangThai(rs.getString("trang_thai"));
                d.setIdNhanVien(rs.getObject("id_nhan_vien") != null ? rs.getInt("id_nhan_vien") : null);
                d.setNgayTao(rs.getTimestamp("ngay_tao"));
                d.setNgayCapNhat(rs.getTimestamp("ngay_cap_nhat"));
                d.setTieuDe(rs.getString("tieu_de"));
                d.setNoiDung(rs.getString("noi_dung"));
                d.setIdTrangTri(rs.getInt("id_trang_tri"));
                d.setIdChuDe(rs.getObject("id_chu_de") != null ? rs.getInt("id_chu_de") : null);
                list.add(d);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
   
    public boolean xoaDonThu(int idDon) throws SQLException {
        Connection conn = DBConnection.getConnection();
        PreparedStatement ps = conn.prepareStatement("DELETE FROM don_thu WHERE idDon = ?");
        ps.setInt(1, idDon);
        int rowsAffected = ps.executeUpdate();
        ps.close();
        conn.close();
        return rowsAffected > 0;
    }
}