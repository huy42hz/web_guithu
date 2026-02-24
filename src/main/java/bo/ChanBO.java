package bo;

import dao.ChanDAO;
import modal.BlockedUser;
import java.util.ArrayList;


public class ChanBO {
    private ChanDAO dao = new ChanDAO();

    public boolean chanNguoiDung(int idNguoiChan, int idBiChan) {
        if (idNguoiChan == idBiChan) return false;
        return dao.chanNguoiDung(idNguoiChan, idBiChan);
    }

    public boolean boChanNguoiDung(int idNguoiChan, int idBiChan) {
        if (idNguoiChan == idBiChan) return false;
        return dao.boChanNguoiDung(idNguoiChan, idBiChan);
    }

    public ArrayList<BlockedUser> layDanhSachBiChan(int idNguoiChan) {
        return dao.layDanhSachBiChan(idNguoiChan);
    }

    public boolean isBlocked(int idNguoiChan, int idBiChan) {
        return dao.isBlocked(idNguoiChan, idBiChan);
    }
}