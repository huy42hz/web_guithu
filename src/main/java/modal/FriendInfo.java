	package modal;
	
	import java.util.Date;
	
	public class FriendInfo {
	    private int idBanBe;
	    private int idBanBeKhac; 
	    private String tenBanBe; 
	    private Date ngayKetBan;
	  
	    public FriendInfo(int idBanBe, int idBanBeKhac, String tenBanBe, Date ngayKetBan) {
	        this.idBanBe = idBanBe;
	        this.idBanBeKhac = idBanBeKhac;
	        this.tenBanBe = tenBanBe;
	        this.ngayKetBan = ngayKetBan;
	    }
	    public int getIdBanBe() { return idBanBe; }
	    public void setIdBanBe(int idBanBe) { this.idBanBe = idBanBe; }
	
	    public int getIdBanBeKhac() { return idBanBeKhac; }
	    public void setIdBanBeKhac(int idBanBeKhac) { this.idBanBeKhac = idBanBeKhac; }
	
	    public String getTenBanBe() { return tenBanBe; }
	    public void setTenBanBe(String tenBanBe) { this.tenBanBe = tenBanBe; }
	
	    public Date getNgayKetBan() { return ngayKetBan; }
	    public void setNgayKetBan(Date ngayKetBan) { this.ngayKetBan = ngayKetBan; }
	}