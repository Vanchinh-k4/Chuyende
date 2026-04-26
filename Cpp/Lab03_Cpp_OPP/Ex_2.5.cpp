#include <iostream>
using namespace std;

// Class thể hiện đóng gói
class HangXe {
private:
    string tenHang;
    int namSanXuat;

public:
    void setThongTin(string ten, int nam) {
        tenHang = ten;
        namSanXuat = nam;
    }

    void hienThi() {
        cout << "Hang xe: " << tenHang << endl;
        cout << "Nam san xuat: " << namSanXuat << endl;
    }
};

int main() {
    HangXe xe1;

    xe1.setThongTin("Toyota", 2020);

    xe1.hienThi();

    return 0;
}
