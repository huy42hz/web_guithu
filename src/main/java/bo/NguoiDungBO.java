package bo;

import java.util.ArrayList;

import dao.NguoiDungDAO;
import modal.NguoiDung;

public class NguoiDungBO {
    private NguoiDungDAO dao = new NguoiDungDAO();
    
    public NguoiDung dangNhap(String email, String matKhau) {
        if (email == null || email.trim().isEmpty() || matKhau == null || matKhau.trim().isEmpty()) {
            return null;
        }
        
        NguoiDung nd = dao.dangNhap(email.trim(), matKhau.trim());
        return nd;
    }
    
    public boolean dangKy(NguoiDung nd) {
        
      
        if (nd.getEmail() == null || nd.getEmail().trim().isEmpty() || 
            nd.getMatKhau() == null || nd.getMatKhau().trim().isEmpty()) {
        
            return false;
        }
        
        boolean result = dao.dangKy(nd);
      
        return result;
    }
    public NguoiDung getById(int id) {
        return dao.getById(id);
    }

    public boolean capNhatDiem(int id, int diemMoi) {
        NguoiDung nd = dao.getById(id);
        if (nd != null) {
            nd.setDiem(diemMoi);
            return dao.capNhatThongTin(nd);
        }
        return false;
    }
    
 
    public ArrayList<NguoiDung> tatCaNguoiDung() {
        return dao.tatCaNguoiDung();
    }


    public boolean capNhatThongTin(NguoiDung nd) {
        if (nd == null || nd.getIdNguoiDung() <= 0) {
            return false;
        }
        return dao.capNhatThongTin(nd);
    }

    public boolean xoaNguoiDung(int id) {
        NguoiDungDAO dao = new NguoiDungDAO();
        return dao.xoaNguoiDung(id);
    }
}