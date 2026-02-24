package bo;

import dao.BanBeDAO;
import dao.NguoiDungDAO;
import modal.YeuCauBanBe;
import modal.BanBe;
import modal.FriendWithStatus;

import java.util.ArrayList;


public class BanBeBO {
    private BanBeDAO dao = new BanBeDAO();

    public boolean guiYeuCau(int idNguoiGui, int idNguoiNhan) {
        if (idNguoiGui == idNguoiNhan) return false;
        return dao.guiYeuCau(idNguoiGui, idNguoiNhan);
    }

    public ArrayList<YeuCauBanBe> layYeuCauCuaToi(int idNguoiNhan) {
        return dao.layYeuCauCuaToi(idNguoiNhan);
    }

    public boolean chapNhanYeuCau(int idYeuCau) {
        return dao.chapNhanYeuCau(idYeuCau);
    }

    public boolean choiYeuCau(int idYeuCau) {
        return dao.choiYeuCau(idYeuCau);
    }

    public ArrayList<FriendWithStatus> layBanBeCuaToi(int idUser) {
        ArrayList<BanBe> dsBanBe = dao.layBanBeCuaToi(idUser);
        NguoiDungDAO nguoiDungDAO = new NguoiDungDAO();
        ArrayList<FriendWithStatus> dsFriends = new ArrayList<>();
        for (BanBe b : dsBanBe) {
            int idBanBeKhac = (b.getIdNguoiDung1() == idUser) ? b.getIdNguoiDung2() : b.getIdNguoiDung1();
            String tenBanBe = nguoiDungDAO.getHoTenById(idBanBeKhac);
            boolean isBlocked = dao.isBlocked(idUser, idBanBeKhac); 
            dsFriends.add(new FriendWithStatus(b.getIdBanBe(), idBanBeKhac, tenBanBe, b.getNgayKetBan(), isBlocked));
        }
        return dsFriends;
    }

    public boolean isBlocked(int idNguoiGui, int idNguoiNhan) {
        return dao.isBlocked(idNguoiGui, idNguoiNhan);
    }
    public ArrayList<Integer> layFriendIds(int idUser) {
        ArrayList<Integer> friendIds = new ArrayList<>();
        ArrayList<BanBe> dsBanBe = dao.layBanBeCuaToi(idUser); 
        for (BanBe b : dsBanBe) {
            int friendId = (b.getIdNguoiDung1() == idUser) ? b.getIdNguoiDung2() : b.getIdNguoiDung1();
            friendIds.add(friendId);
        }
        return friendIds;
    }
}