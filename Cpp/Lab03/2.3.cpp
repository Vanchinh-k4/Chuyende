#include <iostream>
using namespace std;

// Class cha
class NhanVien {
protected:
    string hoTen;
    double luongCoBan;
public:
    NhanVien(string ten, double luong) : hoTen(ten), luongCoBan(luong) {}
    virtual double tinhLuong() {
        return luongCoBan;
    }
    void hienThi() {
        cout << "Ho ten: " << hoTen << ", Luong: " << tinhLuong() << endl;
    }
};

// Class con kế thừa từ NhanVien
class NhanVienBanHang : public NhanVien {
private:
    double doanhSo;
    double hoaHong;
public:
    NhanVienBanHang(string ten, double luong, double ds, double hh)
        : NhanVien(ten, luong), doanhSo(ds), hoaHong(hh) {}
    double tinhLuong() override {
        return luongCoBan + doanhSo * hoaHong;
    }
};

int main() {
    NhanVien nv1("Hoang Ba Cuong", 5000000);
    NhanVienBanHang nv2("Tran Thi Loan", 4000000, 100000000, 0.05);
    
    nv1.hienThi();
    nv2.hienThi();
    return 0;
}
