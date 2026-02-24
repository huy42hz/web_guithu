package modal;

import java.util.Date;

public class YeuCauBanBe {
    private int idYeuCau;
    private int idNguoiGui;
    private int idNguoiNhan;
    private String trangThai;
    private Date ngayGui;

    public int getIdYeuCau() { return idYeuCau; }
    public void setIdYeuCau(int idYeuCau) { this.idYeuCau = idYeuCau; }

    public int getIdNguoiGui() { return idNguoiGui; }
    public void setIdNguoiGui(int idNguoiGui) { this.idNguoiGui = idNguoiGui; }

    public int getIdNguoiNhan() { return idNguoiNhan; }
    public void setIdNguoiNhan(int idNguoiNhan) { this.idNguoiNhan = idNguoiNhan; }

    public String getTrangThai() { return trangThai; }
    public void setTrangThai(String trangThai) { this.trangThai = trangThai; }

    public Date getNgayGui() { return ngayGui; }
    public void setNgayGui(Date ngayGui) { this.ngayGui = ngayGui; }
}