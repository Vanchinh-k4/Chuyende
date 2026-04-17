#include <iostream>
using namespace std;

class SinhVien {
    public:
    string ten;
    int tuoi;
    void hienThi() {
        cout << ten << " - " << tuoi << endl;
    };
};

int main() {
    SinhVien sv1, sv2;
    sv1.ten = "Nguyen"; 
    sv1.tuoi = 20;
    sv2.ten = "Hoang";
    sv2.tuoi = 21;
    sv1.hienThi();
    sv2.hienThi();
}