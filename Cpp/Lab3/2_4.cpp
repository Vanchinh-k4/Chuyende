#include <iostream>
using namespace std;

// Class cha
class Hinh {
public:
    // hàm ảo
    virtual void tinhDienTich() {
        cout << "Khong xac dinh dien tich" << endl;
    }
};

// Class con 1
class HinhChuNhat : public Hinh {
private:
    double dai, rong;

public:
    HinhChuNhat(double d, double r) {
        dai = d;
        rong = r;
    }

    void tinhDienTich() {
        cout << "Dien tich HCN: " << dai * rong << endl;
    }
};

// Class con 2
class HinhTron : public Hinh {
private:
    double banKinh;

public:
    HinhTron(double r) {
        banKinh = r;
    }

    void tinhDienTich() {
        cout << "Dien tich hinh tron: " << 3.14 * banKinh * banKinh << endl;
    }
};

int main() {
    Hinh* h1;
    Hinh* h2;

    HinhChuNhat hcn(5, 3);
    HinhTron ht(4);

    h1 = &hcn;
    h2 = &ht;

    h1->tinhDienTich(); // gọi theo kiểu đa hình
    h2->tinhDienTich();

    return 0;
}