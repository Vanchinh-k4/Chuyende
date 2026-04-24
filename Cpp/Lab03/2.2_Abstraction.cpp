#include <iostream>
using namespace std;

class HinhHoc {
public:
    virtual double tinhDienTich() = 0;  
    virtual double tinhChuVi() = 0;
    virtual ~HinhHoc() {}           
};

class HinhTron : public HinhHoc {
private:
    double banKinh;
public:
    HinhTron(double r) : banKinh(r) {}
    double tinhDienTich() override { return 3.14 * banKinh * banKinh; }
    double tinhChuVi() override { return 2 * 3.14 * banKinh; }
};

int main() {
    HinhTron tron(5);
    cout << "Dien tich hinh tron: " << tron.tinhDienTich() << endl;
    cout << "Chu vi hinh tron: " << tron.tinhChuVi() << endl;
    return 0;
}