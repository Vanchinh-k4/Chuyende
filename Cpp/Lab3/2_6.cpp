#include <iostream>
using namespace std;

// ================== TRỪU TƯỢNG + ĐA HÌNH ==================
class Hinh {
public:
    virtual double tinhDienTich() = 0; // hàm thuần ảo
    virtual void hienThi() = 0;
};

// ================== KẾ THỪA + ĐÓNG GÓI ==================
class HinhChuNhat : public Hinh {
private:
    double dai;
    double rong;

public:
    // constructor
    HinhChuNhat(double d, double r) {
        dai = d;
        rong = r;
    }

    // getter
    double getDai() { return dai; }
    double getRong() { return rong; }

    // setter
    void setDai(double d) {
        if (d > 0) dai = d;
    }

    void setRong(double r) {
        if (r > 0) rong = r;
    }

    // override
    double tinhDienTich() {
        return dai * rong;
    }

    void hienThi() {
        cout << "Hinh chu nhat - Dien tich: " << tinhDienTich() << endl;
    }
};

class HinhTron : public Hinh {
private:
    double banKinh;

public:
    HinhTron(double r) {
        banKinh = r;
    }

    double getBanKinh() { return banKinh; }

    void setBanKinh(double r) {
        if (r > 0) banKinh = r;
    }

    double tinhDienTich() {
        return 3.14 * banKinh * banKinh;
    }

    void hienThi() {
        cout << "Hinh tron - Dien tich: " << tinhDienTich() << endl;
    }
};

// ================== MAIN ==================
int main() {
    Hinh* ds[2];

    HinhChuNhat hcn(5, 3);
    HinhTron ht(4);

    ds[0] = &hcn;
    ds[1] = &ht;

    for (int i = 0; i < 2; i++) {
        ds[i]->hienThi(); // đa hình
    }

    return 0;
}