package modal;

import java.util.Date;

public class MauTrangTri {
    private int idTrangTri;
    private String tenMau;
    private String mauChuDe;
    private String kieuChu;
    private String hinhXemTruoc;
    private Date ngayTao;

    public int getIdTrangTri() { return idTrangTri; }
    public void setIdTrangTri(int idTrangTri) { this.idTrangTri = idTrangTri; }

    public String getTenMau() { return tenMau; }
    public void setTenMau(String tenMau) { this.tenMau = tenMau; }

    public String getMauChuDe() { return mauChuDe; }
    public void setMauChuDe(String mauChuDe) { this.mauChuDe = mauChuDe; }

    public String getKieuChu() { return kieuChu; }
    public void setKieuChu(String kieuChu) { this.kieuChu = kieuChu; }

    public String getHinhXemTruoc() { return hinhXemTruoc; }
    public void setHinhXemTruoc(String hinhXemTruoc) { this.hinhXemTruoc = hinhXemTruoc; }

    public Date getNgayTao() { return ngayTao; }
    public void setNgayTao(Date ngayTao) { this.ngayTao = ngayTao; }
}