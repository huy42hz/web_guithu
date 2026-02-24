package modal;

import java.util.Date;

public class DonThu {
    private int idDon;
    private int idNguoiDung;
    private Integer idThu;  
    private String tenNguoiNhan;
    private String diaChiNhan;
    private String loai;
    private String cachGui;
    private String trangThai;
    private Integer idNhanVien;
    private Date ngayTao;
    private Date ngayCapNhat;
    private String tieuDe;
    private String noiDung;
    private int idTrangTri;
    private Integer idChuDe;

   
    public DonThu() {}

    
    public int getIdDon() { return idDon; }
    public void setIdDon(int idDon) { this.idDon = idDon; }

    public int getIdNguoiDung() { return idNguoiDung; }
    public void setIdNguoiDung(int idNguoiDung) { this.idNguoiDung = idNguoiDung; }

    public Integer getIdThu() { return idThu; }
    public void setIdThu(Integer idThu) { this.idThu = idThu; }

    public String getTenNguoiNhan() { return tenNguoiNhan; }
    public void setTenNguoiNhan(String tenNguoiNhan) { this.tenNguoiNhan = tenNguoiNhan; }

    public String getDiaChiNhan() { return diaChiNhan; }
    public void setDiaChiNhan(String diaChiNhan) { this.diaChiNhan = diaChiNhan; }

    public String getLoai() { return loai; }
    public void setLoai(String loai) { this.loai = loai; }

    public String getCachGui() { return cachGui; }
    public void setCachGui(String cachGui) { this.cachGui = cachGui; }

    public String getTrangThai() { return trangThai; }
    public void setTrangThai(String trangThai) { this.trangThai = trangThai; }

    public Integer getIdNhanVien() { return idNhanVien; }
    public void setIdNhanVien(Integer idNhanVien) { this.idNhanVien = idNhanVien; }

    public Date getNgayTao() { return ngayTao; }
    public void setNgayTao(Date ngayTao) { this.ngayTao = ngayTao; }

    public Date getNgayCapNhat() { return ngayCapNhat; }
    public void setNgayCapNhat(Date ngayCapNhat) { this.ngayCapNhat = ngayCapNhat; }

   
    public String getTieuDe() { return tieuDe; }
    public void setTieuDe(String tieuDe) { this.tieuDe = tieuDe; }

    public String getNoiDung() { return noiDung; }
    public void setNoiDung(String noiDung) { this.noiDung = noiDung; }

    public int getIdTrangTri() { return idTrangTri; }
    public void setIdTrangTri(int idTrangTri) { this.idTrangTri = idTrangTri; }

    public Integer getIdChuDe() { return idChuDe; }
    public void setIdChuDe(Integer idChuDe) { this.idChuDe = idChuDe; }
}