package dao;

import modal.DBConnection;
import modal.Thu;

import java.sql.*;
import java.util.*;

public class ThuDAO {

  
    public ArrayList<Thu> getAllThu() {
        ArrayList<Thu> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT * FROM thu ORDER BY ngay_tao DESC";
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Thu t = new Thu();
                t.setIdThu(rs.getInt("id_thu"));
                t.setIdGui(rs.getInt("id_gui"));
                t.setIdNhan((Integer) rs.getObject("id_nhan"));
                t.setLoai(rs.getString("loai"));
                t.setLaAnDanh(rs.getBoolean("la_an_danh"));
                t.setTieuDe(rs.getString("tieu_de"));
                t.setNoiDung(rs.getString("noi_dung"));
                t.setIdTrangTri(rs.getInt("id_trang_tri"));
                t.setIdChuDe((Integer) rs.getObject("id_chu_de"));
                t.setTrangThai(rs.getString("trang_thai"));
                t.setNgayTao(rs.getTimestamp("ngay_tao"));
                t.setNgayCapNhat(rs.getTimestamp("ngay_cap_nhat"));
                list.add(t);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

   
    public boolean themThu(Thu t) {
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "INSERT INTO thu (id_gui, id_nhan, loai, la_an_danh, tieu_de, noi_dung, id_trang_tri, id_chu_de, trang_thai, ngay_tao) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, GETDATE())";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, t.getIdGui());
            if (t.getIdNhan() != null) ps.setInt(2, t.getIdNhan());
            else ps.setNull(2, java.sql.Types.INTEGER);
            ps.setString(3, t.getLoai());
            ps.setBoolean(4, t.isLaAnDanh());
            ps.setString(5, t.getTieuDe());
            ps.setString(6, t.getNoiDung());
            ps.setInt(7, t.getIdTrangTri());
            if (t.getIdChuDe() != null) ps.setInt(8, t.getIdChuDe());
            else ps.setNull(8, java.sql.Types.INTEGER);
            ps.setString(9, t.getTrangThai());
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
    public ArrayList<Thu> getThuTheoNguoiNhan(int idNguoiNhan) {
        ArrayList<Thu> ds = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT * FROM thu WHERE id_nhan = ? ORDER BY ngay_tao DESC";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, idNguoiNhan);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Thu t = new Thu();
                t.setIdThu(rs.getInt("id_thu"));
                t.setIdGui(rs.getInt("id_gui"));
                t.setIdNhan((Integer) rs.getObject("id_nhan"));
                t.setLoai(rs.getString("loai"));
                t.setLaAnDanh(rs.getBoolean("la_an_danh"));
                t.setTieuDe(rs.getString("tieu_de"));
                t.setNoiDung(rs.getString("noi_dung"));
                t.setTrangThai(rs.getString("trang_thai"));
                t.setNgayTao(rs.getTimestamp("ngay_tao"));
                ds.add(t);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return ds;
    }


  
    public Thu getThuById(int id) {
        Thu t = null;
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT * FROM thu WHERE id_thu = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                t = new Thu();
                t.setIdThu(rs.getInt("id_thu"));
                t.setIdGui(rs.getInt("id_gui"));
                t.setIdNhan((Integer) rs.getObject("id_nhan"));
                t.setLoai(rs.getString("loai"));
                t.setLaAnDanh(rs.getBoolean("la_an_danh"));
                t.setTieuDe(rs.getString("tieu_de"));
                t.setNoiDung(rs.getString("noi_dung"));
                t.setIdTrangTri(rs.getInt("id_trang_tri"));
                t.setIdChuDe((Integer) rs.getObject("id_chu_de"));
                t.setTrangThai(rs.getString("trang_thai"));
                t.setNgayTao(rs.getTimestamp("ngay_tao"));
                t.setNgayCapNhat(rs.getTimestamp("ngay_cap_nhat"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return t;
    }

   
    public boolean capNhatTrangThai(int idThu, String trangThaiMoi) {
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "UPDATE thu SET trang_thai=?, ngay_cap_nhat=GETDATE() WHERE id_thu=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, trangThaiMoi);
            ps.setInt(2, idThu);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

  
    public boolean xoaThu(int idThu) {
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "DELETE FROM thu WHERE id_thu=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, idThu);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public int getSoLuongThu() {
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT COUNT(*) FROM thu";
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (Exception e) {
           
            e.printStackTrace();
        }
        return 0;
    }
}
