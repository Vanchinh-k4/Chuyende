#include <iostream>
using namespace std;

class SinhVien {
public:
    string hoTen;
    int maSV;

    void nhapThongTin() {
        cout << "Nhap ho ten: ";
        getline(cin, hoTen);
        cout << "Nhap ma SV: ";
        cin >> maSV;
    }

    void xuatThongTin() {
        cout << "Ma SV: " << maSV << " - Ho ten: " << hoTen << endl;
    }
};

int main() {
    SinhVien sv1, sv2;

    cout << "=== Nhap thong tin sv1 ===\n";
    sv1.nhapThongTin();
    cout << "\n=== Nhap thong tin sv2 ===\n";
    sv2.nhapThongTin();

    cout << "\n=== Thong tin hai doi tuong ===\n";
    sv1.xuatThongTin();
    sv2.xuatThongTin();

    return 0;
}