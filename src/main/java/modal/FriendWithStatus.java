package modal;

import java.util.Date;

public class FriendWithStatus extends FriendInfo {
    private boolean isBlocked;

    public FriendWithStatus(int idBanBe, int idBanBeKhac, String tenBanBe, Date ngayKetBan, boolean isBlocked) {
        super(idBanBe, idBanBeKhac, tenBanBe, ngayKetBan);
        this.isBlocked = isBlocked;
    }

    public boolean isBlocked() { return isBlocked; }
    public void setBlocked(boolean blocked) { isBlocked = blocked; }
}