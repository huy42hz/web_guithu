package dao;
import modal.DBConnection;
import modal.ChuDeThu;
import java.sql.*;
import java.util.ArrayList;
public class ChuDeThuDAO {
    public ArrayList<ChuDeThu> layTatCaChuDe() {
     ArrayList<ChuDeThu> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT * FROM chu_de_thu ORDER BY ten_chu_de";
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                ChuDeThu c = new ChuDeThu();
                c.setIdChuDe(rs.getInt("id_chu_de"));
                c.setTenChuDe(rs.getString("ten_chu_de"));
                c.setMoTa(rs.getString("mo_ta"));
                c.setLaGoiCaoCap(rs.getBoolean("la_goi_cao_cap"));
                list.add(c);
            }
        } catch (Exception e) {
        }
        return list;
    }
    public ArrayList<ChuDeThu> layChuDeFree() {
     ArrayList<ChuDeThu> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT * FROM chu_de_thu WHERE la_goi_cao_cap = 0 ORDER BY ten_chu_de";
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                ChuDeThu c = new ChuDeThu();
                c.setIdChuDe(rs.getInt("id_chu_de"));
                c.setTenChuDe(rs.getString("ten_chu_de"));
                c.setMoTa(rs.getString("mo_ta"));
                c.setLaGoiCaoCap(false);
                list.add(c);
            }
        } catch (Exception e) {
        }
        return list;
    }
    public ChuDeThu layChuDeTheoId(int id) {
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT * FROM chu_de_thu WHERE id_chu_de = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                ChuDeThu c = new ChuDeThu();
                c.setIdChuDe(rs.getInt("id_chu_de"));
                c.setTenChuDe(rs.getString("ten_chu_de"));
                c.setMoTa(rs.getString("mo_ta"));
                c.setLaGoiCaoCap(rs.getBoolean("la_goi_cao_cap"));
                return c;
            }
        } catch (Exception e) {
        }
        return null;
    }
}