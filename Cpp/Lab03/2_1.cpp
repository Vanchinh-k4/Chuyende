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
    SinhVien sv1; // Object
    sv1.ten = "Thien";
    sv1.tuoi = 22;

    sv1.hienThi();
    return 0;
}