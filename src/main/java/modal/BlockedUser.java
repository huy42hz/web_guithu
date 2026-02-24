package modal;

import java.util.Date;

public class BlockedUser {
    private int idBiChan;
    private String ten;
    private Date ngayChan;

    public BlockedUser(int idBiChan, String ten, Date ngayChan) {
        this.idBiChan = idBiChan;
        this.ten = ten;
        this.ngayChan = ngayChan;
    }

    
    public int getIdBiChan() { 
    	return idBiChan; }
    public void setIdBiChan(int idBiChan) { 
    	this.idBiChan = idBiChan; 
    	}

    public String getTen() { 
    	return ten;
    	}
    public void setTen(String ten) { 
    	this.ten = ten; 
    	}

    public Date getNgayChan() { 
    	return ngayChan;
    	}
    public void setNgayChan(Date ngayChan) {
    	this.ngayChan = ngayChan; 
    	}
}