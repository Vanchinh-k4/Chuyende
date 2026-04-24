#include <iostream>
using namespace std;

// Class cha
class NhanVien {
protected:
    string ten;
    int tuoi;

public:
    void nhap() {
        cout << "Nhap ten: ";
        getline(cin, ten);
        cout << "Nhap tuoi: ";
        cin >> tuoi;
        cin.ignore();
    }

    void hienThi() {
        cout << "Ten: " << ten << endl;
        cout << "Tuoi: " << tuoi << endl;
    }
};

// Class con kế thừa từ NhanVien
class NhanVienVanPhong : public NhanVien {
private:
    double luong;

public:
    void nhapLuong() {
        cout << "Nhap luong: ";
        cin >> luong;
    }

    void hienThiDayDu() {
        hienThi(); // dùng lại từ class cha
        cout << "Luong: " << luong << endl;
    }
};

int main() {
    NhanVienVanPhong nv;

    nv.nhap();
    nv.nhapLuong();

    cout << "\nThong tin nhan vien:\n";
    nv.hienThiDayDu();

    return 0;
}