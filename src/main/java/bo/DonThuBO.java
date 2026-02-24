package bo;

import dao.DonThuDAO;
import dao.ChuDeThuDAO;
import dao.MauTrangTriDAO;
import dao.NguoiDungDAO;
import dao.ThuDAO;
import modal.DonThu;
import modal.ChuDeThu;
import modal.MauTrangTri;
import modal.NguoiDung;
import java.util.ArrayList;


public class DonThuBO {
    private DonThuDAO donThuDAO = new DonThuDAO();
    private ChuDeThuDAO chuDeDAO = new ChuDeThuDAO();
    private MauTrangTriDAO mauDAO = new MauTrangTriDAO();
    private NguoiDungDAO nguoiDungDAO = new NguoiDungDAO();

    public ArrayList<ChuDeThu> layChuDe() {
        return chuDeDAO.layTatCaChuDe();
    }

    public ArrayList<MauTrangTri> layMauTrangTri() {
        return mauDAO.layTatCaMau();
    }

    public boolean datVietThuTay(int idUser, int idChuDe, int idTrangTri, String tenNguoiNhan, String diaChiNhan, String noiDung) {
        try {
            ChuDeThu chuDe = chuDeDAO.layChuDeTheoId(idChuDe);
            if (chuDe != null && chuDe.isLaGoiCaoCap()) {
                NguoiDung user = nguoiDungDAO.getById(idUser);
                if (user.getDiem() < 100) {
                    return false;
                }
            }

            DonThu don = new DonThu();
            don.setIdNguoiDung(idUser);
            don.setIdThu(null);
            don.setTenNguoiNhan(tenNguoiNhan);
            don.setDiaChiNhan(diaChiNhan);
            don.setLoai("thu_tay");
            don.setCachGui("postal");
            don.setTrangThai("dang_xu_ly");
            don.setTieuDe("Thư tay yêu thương");
            don.setNoiDung(noiDung);
            don.setIdTrangTri(idTrangTri);
            don.setIdChuDe(idChuDe);

            boolean ok = donThuDAO.themDonThu(don);

            if (ok) {
                NguoiDung user = nguoiDungDAO.getById(idUser);
                if (user != null) {
                    user.setDiem(user.getDiem() + 5);
                    nguoiDungDAO.capNhatThongTin(user);
                }
            }
            return ok;
        } catch (Exception e) {
            return false;
        }
    }

    public ArrayList<DonThu> layDonThuCuaUser(int idUser) {
        return donThuDAO.layDonThuCuaUser(idUser);
    }

    public ArrayList<DonThu> layDonThuChoDuyet() {
        return donThuDAO.layDonThuChoDuyet();
    }

    public boolean duyetDonThu(int idDon, int idNhanVien) {
        try {
            DonThu don = new DonThu();
            don.setIdDon(idDon);
            don.setTrangThai("da_gui");
            don.setIdNhanVien(idNhanVien);
            boolean ok = donThuDAO.capNhatDonThu(don);

            return ok;
        } catch (Exception e) {
            return false;
        }
    }

    public int getSoLuongUser() {
        return nguoiDungDAO.getSoLuongUser();
    }

    public int getSoLuongThu() {
        ThuDAO thuDAO = new ThuDAO();
        return thuDAO.getSoLuongThu();
    }

    public DonThu layDonThuTheoId(int idDon) {
        return donThuDAO.layDonThuTheoId(idDon);
    }

    public boolean xoaDonThu(int idDon) {
        try {
            return donThuDAO.xoaDonThu(idDon);
        } catch (Exception e) {
            return false;
        }
    }
}