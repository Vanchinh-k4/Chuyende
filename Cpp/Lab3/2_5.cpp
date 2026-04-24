#include <iostream>
using namespace std;

class TaiKhoan {
private:
    string tenDangNhap;
    string matKhau;
    double soDu;

public:
    // constructor
    TaiKhoan(string user, string pass, double tien) {
        tenDangNhap = user;
        matKhau = pass;
        soDu = tien;
    }

    // getter
    string getTenDangNhap() {
        return tenDangNhap;
    }

    double getSoDu() {
        return soDu;
    }

    // setter (có kiểm tra)
    void doiMatKhau(string passCu, string passMoi) {
        if (passCu == matKhau) {
            matKhau = passMoi;
            cout << "Doi mat khau thanh cong" << endl;
        } else {
            cout << "Mat khau cu khong dung" << endl;
        }
    }

    void napTien(double tien) {
        if (tien > 0) {
            soDu += tien;
        }
    }

    void rutTien(double tien) {
        if (tien > 0 && tien <= soDu) {
            soDu -= tien;
        } else {
            cout << "So du khong du" << endl;
        }
    }
};

int main() {
    TaiKhoan tk("admin", "123456", 1000);

    cout << "Ten dang nhap: " << tk.getTenDangNhap() << endl;
    cout << "So du ban dau: " << tk.getSoDu() << endl;

    tk.napTien(500);
    tk.rutTien(300);

    cout << "So du sau giao dich: " << tk.getSoDu() << endl;

    tk.doiMatKhau("123456", "abc123");

    return 0;
}