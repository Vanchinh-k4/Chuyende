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

    sv1.ten = "Thong";
    sv1.tuoi = 22;

    sv2.ten = "Ngoc";
    sv2.tuoi = 23;

    sv1.hienThi();
    sv2.hienThi();

    return 0;
}