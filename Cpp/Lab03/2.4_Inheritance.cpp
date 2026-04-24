#include <iostream>
using namespace std;

class NhanVien {
protected:
    string maNV, hoTen;
public:
    NhanVien(string ma, string ten) : maNV(ma), hoTen(ten) {}
    void thongTin() {
        cout << maNV << " - " << hoTen;
    }
};

class NhanVienVP : public NhanVien {
private:
    double luongCoBan;
public:
    NhanVienVP(string ma, string ten, double luong) 
        : NhanVien(ma, ten), luongCoBan(luong) {}

    void thongTin() {
        NhanVien::thongTin();
        cout << " - Luong VP: " << luongCoBan << endl;
    }
};

int main() {
    NhanVienVP nv("NV001", "Tran Thi B", 8500000);
    nv.thongTin();
    return 0;
}