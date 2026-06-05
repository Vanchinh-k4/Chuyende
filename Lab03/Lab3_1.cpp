#include <iostream>
using namespace std;

// Class 
class SinhVien {
public:
    string ten;
    int tuoi;

    void hienThi() {
        cout << ten << " - " << tuoi << endl;
    }
};

int main() {
    // Object 
    SinhVien sv1;
    SinhVien sv2;
    sv1.ten = "Thanh";
    sv1.tuoi = 20;

    sv2.ten = "Nam";
    sv2.tuoi = 17;

    sv1.hienThi();
    sv2.hienThi();

    return 0;
}
