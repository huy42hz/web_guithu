package dao;
import modal.DBConnection;
import modal.PhanHoi;
import java.sql.*;
import java.util.ArrayList;


public class PhanHoiDAO {

    public ArrayList<PhanHoi> getPhanHoiTheoThu(int idThu) {
        ArrayList<PhanHoi> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT * FROM phan_hoi WHERE id_thu_cha=? ORDER BY ngay_tao ASC";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, idThu);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                PhanHoi p = new PhanHoi();
                p.setIdPhanHoi(rs.getInt("id_phan_hoi"));
                p.setIdThuCha(rs.getInt("id_thu_cha"));
                p.setIdGui(rs.getInt("id_gui"));
                p.setNoiDung(rs.getString("noi_dung"));
                p.setNgayTao(rs.getTimestamp("ngay_tao"));
                list.add(p);
            }

        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    public boolean themPhanHoi(PhanHoi p) {
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "INSERT INTO phan_hoi (id_thu_cha, id_gui, noi_dung, ngay_tao) VALUES (?, ?, ?, GETDATE())";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, p.getIdThuCha());
            ps.setInt(2, p.getIdGui());
            ps.setString(3, p.getNoiDung());
            return ps.executeUpdate() > 0;

        } catch (Exception e) { e.printStackTrace(); }
        return false;
    }
}
