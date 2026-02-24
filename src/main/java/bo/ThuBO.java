package bo;

import java.util.ArrayList;
import java.util.Random;
import dao.ThuDAO;
import dao.NguoiDungDAO;
import modal.Thu;
import modal.NguoiDung;


public class ThuBO {
    private ChanBO chanBO = new ChanBO();
    private ThuDAO dao = new ThuDAO();
    private NguoiDungDAO nguoiDungDAO = new NguoiDungDAO();

    public ArrayList<Thu> layThuCuaNguoiNhan(int idNguoiNhan) {
        return dao.getThuTheoNguoiNhan(idNguoiNhan);
    }

    public boolean guiThuTraLoi(int idNguoiGui, int idThuGoc, String tieuDe, String noiDung, boolean anDanh) {
        Thu thuGoc = dao.getThuById(idThuGoc);
        if (thuGoc == null) return false;
        Integer idNguoiNhan = thuGoc.getIdGui();
       
        if (chanBO.isBlocked(idNguoiNhan, idNguoiGui)) {
            return false;
        }

        Thu t = new Thu();
        t.setIdGui(idNguoiGui);
        t.setIdNhan(idNguoiNhan);
        if (tieuDe == null || tieuDe.trim().isEmpty()) {
            t.setTieuDe("RE: " + thuGoc.getTieuDe());
        } else {
            t.setTieuDe(tieuDe.trim());
        }
        t.setNoiDung(noiDung);
        t.setLoai("online");
        t.setLaAnDanh(anDanh);
        t.setIdTrangTri(1);
        t.setTrangThai("da_gui");

        boolean ok = dao.themThu(t);
        if (ok) tangDiem(idNguoiGui);
        return ok;
    }

    private void tangDiem(int id) {
        NguoiDung nd = nguoiDungDAO.getById(id);
        if (nd != null) {
            nd.setDiem(nd.getDiem() + 1);
            nguoiDungDAO.capNhatThongTin(nd);
        }
    }

    public ArrayList<Thu> getTatCaThu() {
        return dao.getAllThu();
    }

    public NguoiDung guiThuNgauNhien(Thu t) {
        Integer idNguoiNhan = chonNguoiNhanNgauNhien(t.getIdGui());
        if (idNguoiNhan == null) return null;
        NguoiDung nguoiNhan = nguoiDungDAO.getById(idNguoiNhan);
        if (nguoiNhan == null) return null;

        if (chanBO.isBlocked(idNguoiNhan, t.getIdGui())) {
            return null;
        }

        t.setIdNhan(idNguoiNhan);
        boolean ok = dao.themThu(t);
        if (!ok) return null;
        tangDiemNguoiGui(t.getIdGui());
        return nguoiNhan;
    }

    private Integer chonNguoiNhanNgauNhien(int idNguoiGui) {
        ArrayList<NguoiDung> list = nguoiDungDAO.tatCaNguoiDung();
        list.removeIf(u -> u.getIdNguoiDung() == idNguoiGui);
        if (list.isEmpty()) return null;
        int index = new Random().nextInt(list.size());
        return list.get(index).getIdNguoiDung();
    }

    private void tangDiemNguoiGui(int idNguoiGui) {
        NguoiDung nd = nguoiDungDAO.getById(idNguoiGui);
        if (nd != null) {
            int diemMoi = nd.getDiem() + 1;
            nd.setDiem(diemMoi);
            nguoiDungDAO.capNhatThongTin(nd);
        }
    }

    public Thu layThuTheoId(int id) {
        return dao.getThuById(id);
    }

    public boolean capNhatTrangThai(int idThu, String trangThaiMoi) {
        return dao.capNhatTrangThai(idThu, trangThaiMoi);
    }

    public boolean xoaThu(int idThu) {
        return dao.xoaThu(idThu);
    }

    public boolean guiThuChoBanBe(Thu thu) {
        try {
            if (chanBO.isBlocked(thu.getIdNhan(), thu.getIdGui())) {
                return false;
            }

            boolean ok = dao.themThu(thu);
            if (ok) {
                tangDiemNguoiGui(thu.getIdGui());
            }
            return ok;
        } catch (Exception e) {
            return false;
        }
    }

    public boolean guiThu(Thu thu) {
        try {
            if (chanBO.isBlocked(thu.getIdNhan(), thu.getIdGui())) {
                return false;
            }

            boolean ok = dao.themThu(thu);
            if (ok) {
                tangDiemNguoiGui(thu.getIdGui());
            }
            return ok;
        } catch (Exception e) {
            return false;
        }
    }
}