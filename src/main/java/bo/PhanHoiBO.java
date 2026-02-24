package bo;

import dao.PhanHoiDAO;
import modal.PhanHoi;

import java.util.List;

public class PhanHoiBO {

    private PhanHoiDAO dao = new PhanHoiDAO();

    public List<PhanHoi> layPhanHoiTheoThu(int idThu) {
        return dao.getPhanHoiTheoThu(idThu);
    }

    public boolean themPhanHoi(PhanHoi p) {
        if (p == null || p.getNoiDung() == null || p.getNoiDung().trim().isEmpty())
            return false;

        p.setNoiDung(p.getNoiDung().trim());
        return dao.themPhanHoi(p);
    }
}
