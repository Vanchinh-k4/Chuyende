#include <iostream>
using namespace std;

// Khai báo Class
class SinhVien {
public:
    string ten;
    int tuoi;

    void hienThi() {
        cout << "Ten: " << ten << endl;
        cout << "Tuoi: " << tuoi << endl;
    }
};

int main() {
    // Tạo Object từ Class
    SinhVien sv1;
    SinhVien sv2;

    // Gán dữ liệu cho từng Object
    sv1.ten = "An";
    sv1.tuoi = 20;

    sv2.ten = "Binh";
    sv2.tuoi = 22;

    // Gọi phương thức
    cout << "Thong tin sv1:" << endl;
    sv1.hienThi();

    cout << "\nThong tin sv2:" << endl;
    sv2.hienThi();

    return 0;
}