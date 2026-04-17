#include <iostream>
using namespace std;

class NhanVien {
private:
    string maNV;
protected:
    string hoTen;
public:
    NhanVien(string ma, string ten) : maNV(ma), hoTen(ten) {}
    virtual double tinhLuong() = 0; 
    string getMaNV() { return maNV; }
};

// Ke thua
class NVFullTime : public NhanVien {
    double luongCoBan;
public:
    NVFullTime(string ma, string ten, double lcb) : NhanVien(ma, ten), luongCoBan(lcb) {}
    double tinhLuong() override { return luongCoBan; }
};

class NVPartTime : public NhanVien {
    int soGio;
    double luongMoiGio;
public:
    NVPartTime(string ma, string ten, int gio, double lmg)
        : NhanVien(ma, ten), soGio(gio), luongMoiGio(lmg) {}
    double tinhLuong() override { return soGio * luongMoiGio; }
};

int main() {
    NhanVien* ds[2];
    ds[0] = new NVFullTime("FT01", "An", 10000000);
    ds[1] = new NVPartTime("PT01", "Binh", 80, 50000);

    for (int i = 0; i < 2; i++) {
        cout << ds[i]->getMaNV() << " - Luong: " << ds[i]->tinhLuong() << endl;
        delete ds[i];
    }
    return 0;
}
