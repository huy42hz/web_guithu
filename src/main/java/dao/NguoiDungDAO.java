package dao;
import modal.DBConnection;
import modal.NguoiDung;
import java.sql.*;
import java.util.*;

public class NguoiDungDAO {
    public NguoiDung dangNhap(String email, String matKhau) {
        NguoiDung nd = null;
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT * FROM nguoi_dung WHERE email = ? AND mat_khau = ? AND trang_thai = 'active'";
           
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, email);
            ps.setString(2, matKhau);
           
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                nd = new NguoiDung();
                nd.setIdNguoiDung(rs.getInt("id_nguoi_dung"));
                nd.setHoTen(rs.getString("ho_ten"));
                nd.setEmail(rs.getString("email"));
                nd.setMatKhau(rs.getString("mat_khau"));
                nd.setDiaChi(rs.getString("dia_chi"));
                nd.setVaiTro(rs.getString("vai_tro"));
                nd.setIdCapDo(rs.getInt("id_cap_do"));
                nd.setDiem(rs.getInt("diem"));
                nd.setTrangThai(rs.getString("trang_thai"));
                nd.setNgayTao(rs.getTimestamp("ngay_tao"));
                nd.setNgayCapNhat(rs.getTimestamp("ngay_cap_nhat"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return nd;
    }
   
    public boolean dangKy(NguoiDung nd) {
       
        try (Connection conn = DBConnection.getConnection()) {
           
            String sql = "INSERT INTO nguoi_dung (ho_ten, email, mat_khau, dia_chi, vai_tro, id_cap_do, diem, trang_thai, ngay_tao) " +
                         "VALUES (?, ?, ?, ?, ?, ?, ?, ?, GETDATE())";
           
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, nd.getHoTen());
            ps.setString(2, nd.getEmail());
            ps.setString(3, nd.getMatKhau());
            ps.setString(4, nd.getDiaChi());
            ps.setString(5, nd.getVaiTro());
            ps.setInt(6, nd.getIdCapDo());
            ps.setInt(7, nd.getDiem());
            ps.setString(8, nd.getTrangThai());
           
            int result = ps.executeUpdate();
            return result > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
    
    public ArrayList<NguoiDung> tatCaNguoiDung() {
        ArrayList<NguoiDung> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement("SELECT * FROM nguoi_dung");
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                NguoiDung nd = new NguoiDung();
                nd.setIdNguoiDung(rs.getInt("id_nguoi_dung"));
                nd.setHoTen(rs.getString("ho_ten"));
                nd.setEmail(rs.getString("email"));
                nd.setDiaChi(rs.getString("dia_chi"));
                nd.setVaiTro(rs.getString("vai_tro"));
                nd.setDiem(rs.getInt("diem"));
                nd.setTrangThai(rs.getString("trang_thai"));
                list.add(nd);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
    public NguoiDung getById(int id) {
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT * FROM nguoi_dung WHERE id_nguoi_dung = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                NguoiDung nd = new NguoiDung();
                nd.setIdNguoiDung(rs.getInt("id_nguoi_dung"));
                nd.setHoTen(rs.getString("ho_ten"));
                nd.setEmail(rs.getString("email"));
                nd.setDiaChi(rs.getString("dia_chi"));
                nd.setVaiTro(rs.getString("vai_tro"));
                nd.setDiem(rs.getInt("diem"));
                return nd;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }
    public String getHoTenById(int id) {
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT ho_ten FROM nguoi_dung WHERE id_nguoi_dung = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getString("ho_ten");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return "Không xác định";
    }
    public NguoiDung getNguoiDungById(int id) {
        return getById(id);
    }
    public boolean capNhatThongTin(NguoiDung nd) {
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "UPDATE nguoi_dung SET ho_ten=?, email=?, mat_khau=?, vai_tro=?, trang_thai=?, dia_chi=?, diem=?, id_cap_do=?, ngay_cap_nhat=GETDATE() WHERE id_nguoi_dung=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, nd.getHoTen());
            ps.setString(2, nd.getEmail());
            ps.setString(3, nd.getMatKhau());
            ps.setString(4, nd.getVaiTro());
            ps.setString(5, nd.getTrangThai());
            ps.setString(6, nd.getDiaChi());
            ps.setInt(7, nd.getDiem());
            ps.setInt(8, nd.getIdCapDo());
            ps.setInt(9, nd.getIdNguoiDung());
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    public int getSoLuongUser() {
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT COUNT(*) FROM nguoi_dung WHERE trang_thai = 'active'";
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
    public boolean xoaNguoiDung(int id) {
        try (Connection conn = DBConnection.getConnection()) {
          
           
            String sql = "DELETE FROM nguoi_dung WHERE id_nguoi_dung = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, id);
           
            int rowsAffected = ps.executeUpdate();
            boolean ok = rowsAffected > 0;
            return ok;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}