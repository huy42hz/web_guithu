package dao;
import modal.DBConnection;
import modal.BlockedUser;
import java.sql.*;
import java.util.ArrayList;

public class ChanDAO {
    public boolean chanNguoiDung(int idNguoiChan, int idBiChan) {
        try (Connection conn = DBConnection.getConnection()) {
            String checkSql = "SELECT * FROM chan_nguoi_dung WHERE id_nguoi_chan = ? AND id_bi_chan = ?";
            PreparedStatement checkPs = conn.prepareStatement(checkSql);
            checkPs.setInt(1, idNguoiChan);
            checkPs.setInt(2, idBiChan);
            if (checkPs.executeQuery().next()) {
                return false;
            }
            String sql = "INSERT INTO chan_nguoi_dung (id_nguoi_chan, id_bi_chan) VALUES (?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, idNguoiChan);
            ps.setInt(2, idBiChan);
            boolean ok = ps.executeUpdate() > 0;
            return ok;
        } catch (Exception e) {
        }
        return false;
    }
    public boolean boChanNguoiDung(int idNguoiChan, int idBiChan) {
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "DELETE FROM chan_nguoi_dung WHERE id_nguoi_chan = ? AND id_bi_chan = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, idNguoiChan);
            ps.setInt(2, idBiChan);
            boolean ok = ps.executeUpdate() > 0;
            return ok;
        } catch (Exception e) {
        }
        return false;
    }
    public ArrayList<BlockedUser> layDanhSachBiChan(int idNguoiChan) {
     ArrayList<BlockedUser> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT cn.id_bi_chan, nd.ho_ten, cn.ngay_chan FROM chan_nguoi_dung cn JOIN nguoi_dung nd ON cn.id_bi_chan = nd.id_nguoi_dung WHERE cn.id_nguoi_chan = ? ORDER BY cn.ngay_chan DESC";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, idNguoiChan);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                BlockedUser b = new BlockedUser(rs.getInt("id_bi_chan"), rs.getString("ho_ten"), rs.getTimestamp("ngay_chan"));
                list.add(b);
            }
        } catch (Exception e) {
        }
        return list;
    }
    public boolean isBlocked(int idNguoiChan, int idBiChan) {
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT * FROM chan_nguoi_dung WHERE id_nguoi_chan = ? AND id_bi_chan = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, idNguoiChan);
            ps.setInt(2, idBiChan);
            return ps.executeQuery().next();
        } catch (Exception e) {
        }
        return false;
    }
}