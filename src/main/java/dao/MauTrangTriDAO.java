package dao;
import modal.DBConnection;
import modal.MauTrangTri;
import java.sql.*;
import java.util.ArrayList;

public class MauTrangTriDAO {
    public ArrayList<MauTrangTri> layTatCaMau() {
        ArrayList<MauTrangTri> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT * FROM mau_trang_tri ORDER BY ten_mau";
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                MauTrangTri m = new MauTrangTri();
                m.setIdTrangTri(rs.getInt("id_trang_tri"));
                m.setTenMau(rs.getString("ten_mau"));
                m.setMauChuDe(rs.getString("mau_chu_de"));
                m.setKieuChu(rs.getString("kieu_chu"));
                m.setHinhXemTruoc(rs.getString("hinh_xem_truoc"));
                m.setNgayTao(rs.getTimestamp("ngay_tao"));
                list.add(m);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
    
    public MauTrangTri layMauTheoId(int id) {
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT * FROM mau_trang_tri WHERE id_trang_tri = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                MauTrangTri m = new MauTrangTri();
                m.setIdTrangTri(rs.getInt("id_trang_tri"));
                m.setTenMau(rs.getString("ten_mau"));
                m.setMauChuDe(rs.getString("mau_chu_de"));
                m.setKieuChu(rs.getString("kieu_chu"));
                m.setHinhXemTruoc(rs.getString("hinh_xem_truoc"));
                m.setNgayTao(rs.getTimestamp("ngay_tao"));
                return m;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }
}