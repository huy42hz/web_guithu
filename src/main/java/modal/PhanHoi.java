package modal;

import java.sql.Timestamp;

public class PhanHoi {
    private int idPhanHoi;
    private int idThuCha;
    private int idGui;
    private String noiDung;
    private Timestamp ngayTao;

    public int getIdPhanHoi() {
        return idPhanHoi;
    }

    public void setIdPhanHoi(int idPhanHoi) {
        this.idPhanHoi = idPhanHoi;
    }

    public int getIdThuCha() {
        return idThuCha;
    }

    public void setIdThuCha(int idThuCha) {
        this.idThuCha = idThuCha;
    }

    public int getIdGui() {
        return idGui;
    }

    public void setIdGui(int idGui) {
        this.idGui = idGui;
    }

    public String getNoiDung() {
        return noiDung;
    }

    public void setNoiDung(String noiDung) {
        this.noiDung = noiDung;
    }

    public Timestamp getNgayTao() {
        return ngayTao;
    }

    public void setNgayTao(Timestamp ngayTao) {
        this.ngayTao = ngayTao;
    }
}
