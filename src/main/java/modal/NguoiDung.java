package modal;

import java.util.Date;

public class NguoiDung {
    private int idNguoiDung;
    private String hoTen;
    private String email;
    private String matKhau;
    private String diaChi;
    private String vaiTro;
    private int idCapDo;
    private int diem;
    private String trangThai;
    private Date ngayTao;
    private Date ngayCapNhat;

 
    public NguoiDung() {}

 
    public NguoiDung(String hoTen, String email, String matKhau, String diaChi) {
        this.hoTen = hoTen;
        this.email = email;
        this.matKhau = matKhau;
        this.diaChi = diaChi;
        this.vaiTro = "user";
        this.idCapDo = 1;
        this.diem = 0;
        this.trangThai = "active";
    }

  
    public int getIdNguoiDung() { return idNguoiDung; }
    public void setIdNguoiDung(int idNguoiDung) { this.idNguoiDung = idNguoiDung; }

    public String getHoTen() { return hoTen; }
    public void setHoTen(String hoTen) { this.hoTen = hoTen; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getMatKhau() { return matKhau; }
    public void setMatKhau(String matKhau) { this.matKhau = matKhau; }

    public String getDiaChi() { return diaChi; }
    public void setDiaChi(String diaChi) { this.diaChi = diaChi; }

    public String getVaiTro() { return vaiTro; }
    public void setVaiTro(String vaiTro) { this.vaiTro = vaiTro; }

    public int getIdCapDo() { return idCapDo; }
    public void setIdCapDo(int idCapDo) { this.idCapDo = idCapDo; }

    public int getDiem() { return diem; }
    public void setDiem(int diem) { this.diem = diem; }

    public String getTrangThai() { return trangThai; }
    public void setTrangThai(String trangThai) { this.trangThai = trangThai; }

    public Date getNgayTao() { return ngayTao; }
    public void setNgayTao(Date ngayTao) { this.ngayTao = ngayTao; }

    public Date getNgayCapNhat() { return ngayCapNhat; }
    public void setNgayCapNhat(Date ngayCapNhat) { this.ngayCapNhat = ngayCapNhat; }

   
    
}