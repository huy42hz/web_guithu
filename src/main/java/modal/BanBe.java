package modal;

import java.util.Date;

public class BanBe {
    private int idBanBe;
    private int idNguoiDung1;
    private int idNguoiDung2;
    private Date ngayKetBan;

    public int getIdBanBe() { 
    	return idBanBe; 
    	}
    public void setIdBanBe(int idBanBe) { 
    	this.idBanBe = idBanBe; 
    	}

    public int getIdNguoiDung1() { 
    	return idNguoiDung1; 
    	}
    public void setIdNguoiDung1(int idNguoiDung1) { 
    	this.idNguoiDung1 = idNguoiDung1; 
    	}

    public int getIdNguoiDung2() { 
    	return idNguoiDung2; 
    	}
    public void setIdNguoiDung2(int idNguoiDung2) { 
    	this.idNguoiDung2 = idNguoiDung2; 
    	}

    public Date getNgayKetBan() { 
    	return ngayKetBan; 
    	}
    public void setNgayKetBan(Date ngayKetBan) { 
    	this.ngayKetBan = ngayKetBan; 
    	}
}