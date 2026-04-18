#include <iostream>
using namespace std;

class SinhVien {
public:
    string ten;
    int tuoi;

    void hienThi() {
        cout << "Ten: " << ten << ", Tuoi: " << tuoi << endl;
    }
};

int main() {
    SinhVien sv1;
    SinhVien sv2;

    sv1.ten = "Nhiên";
    sv1.tuoi = 20;

    sv2.ten = "An";
    sv2.tuoi = 22;

    sv1.hienThi();
    sv2.hienThi();

    return 0;
}