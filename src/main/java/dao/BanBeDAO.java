package dao;
import modal.DBConnection;
import modal.BanBe;
import modal.YeuCauBanBe;
import java.sql.*;
import java.util.ArrayList;

public class BanBeDAO {
    public boolean guiYeuCau(int idNguoiGui, int idNguoiNhan) {
        try (Connection conn = DBConnection.getConnection()) {
            String checkSql = "SELECT * FROM yeu_cau_ban_be WHERE id_nguoi_gui = ? AND id_nguoi_nhan = ?";
            PreparedStatement checkPs = conn.prepareStatement(checkSql);
            checkPs.setInt(1, idNguoiGui);
            checkPs.setInt(2, idNguoiNhan);
            if (checkPs.executeQuery().next()) {
                return false;
            }
            String sql = "INSERT INTO yeu_cau_ban_be (id_nguoi_gui, id_nguoi_nhan) VALUES (?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, idNguoiGui);
            ps.setInt(2, idNguoiNhan);
            boolean ok = ps.executeUpdate() > 0;
            return ok;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
    public ArrayList<YeuCauBanBe> layYeuCauCuaToi(int idNguoiNhan) {
        ArrayList<YeuCauBanBe> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT * FROM yeu_cau_ban_be WHERE id_nguoi_nhan = ? AND trang_thai = 'pending' ORDER BY ngay_gui DESC";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, idNguoiNhan);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                YeuCauBanBe y = new YeuCauBanBe();
                y.setIdYeuCau(rs.getInt("id_yeu_cau"));
                y.setIdNguoiGui(rs.getInt("id_nguoi_gui"));
                y.setIdNguoiNhan(rs.getInt("id_nguoi_nhan"));
                y.setTrangThai(rs.getString("trang_thai"));
                y.setNgayGui(rs.getTimestamp("ngay_gui"));
                list.add(y);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
    public boolean chapNhanYeuCau(int idYeuCau) {
        try (Connection conn = DBConnection.getConnection()) {
            String updateReq = "UPDATE yeu_cau_ban_be SET trang_thai = 'accepted' WHERE id_yeu_cau = ?";
            PreparedStatement ps1 = conn.prepareStatement(updateReq);
            ps1.setInt(1, idYeuCau);
            int rowsUpdated = ps1.executeUpdate();
           
            if (rowsUpdated == 0) return false;
           
            String getIds = "SELECT id_nguoi_gui, id_nguoi_nhan FROM yeu_cau_ban_be WHERE id_yeu_cau = ?";
            PreparedStatement ps2 = conn.prepareStatement(getIds);
            ps2.setInt(1, idYeuCau);
            ResultSet rs = ps2.executeQuery();
            if (rs.next()) {
                int id1 = rs.getInt("id_nguoi_gui");
                int id2 = rs.getInt("id_nguoi_nhan");
                int minId = Math.min(id1, id2);
                int maxId = Math.max(id1, id2);
                String addFriend = "INSERT INTO ban_be (id_nguoi_dung_1, id_nguoi_dung_2) VALUES (?, ?)";
                PreparedStatement ps3 = conn.prepareStatement(addFriend);
                ps3.setInt(1, minId);
                ps3.setInt(2, maxId);
                int rowsInserted = ps3.executeUpdate();
                return rowsInserted > 0;
            }
            return false;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    public boolean choiYeuCau(int idYeuCau) {
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "delete yeu_cau_ban_be where id_yeu_cau =?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, idYeuCau);
            boolean ok = ps.executeUpdate() > 0;
            return ok;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
  
    public ArrayList<BanBe> layBanBeCuaToi(int idUser) {
        ArrayList<BanBe> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT bb.*, CASE WHEN cn.id_chan IS NOT NULL THEN 1 ELSE 0 END as is_blocked FROM ban_be bb LEFT JOIN chan_nguoi_dung cn ON (bb.id_nguoi_dung_1 = cn.id_nguoi_chan AND bb.id_nguoi_dung_2 = cn.id_bi_chan) OR (bb.id_nguoi_dung_2 = cn.id_nguoi_chan AND bb.id_nguoi_dung_1 = cn.id_bi_chan)WHERE bb.id_nguoi_dung_1 = ? OR bb.id_nguoi_dung_2 = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, idUser);
            ps.setInt(2, idUser);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                BanBe b = new BanBe();
                b.setIdBanBe(rs.getInt("id_ban_be"));
                b.setIdNguoiDung1(rs.getInt("id_nguoi_dung_1"));
                b.setIdNguoiDung2(rs.getInt("id_nguoi_dung_2"));
                b.setNgayKetBan(rs.getTimestamp("ngay_ket_ban"));
                list.add(b);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
    public boolean isFriend(int id1, int id2) {
        try (Connection conn = DBConnection.getConnection()) {
            int minId = Math.min(id1, id2);
            int maxId = Math.max(id1, id2);
            String sql = "SELECT * FROM ban_be WHERE id_nguoi_dung_1 = ? AND id_nguoi_dung_2 = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, minId);
            ps.setInt(2, maxId);
            boolean isFriend = ps.executeQuery().next();
            return isFriend;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
    public boolean isBlocked(int idNguoiGui, int idNguoiNhan) {
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT * FROM chan_nguoi_dung WHERE id_nguoi_chan = ? AND id_bi_chan = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, idNguoiGui);
            ps.setInt(2, idNguoiNhan);
            return ps.executeQuery().next();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
}