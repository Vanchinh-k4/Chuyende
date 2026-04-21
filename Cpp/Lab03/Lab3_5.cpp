#include <iostream>
using namespace std;

class TaiKhoan {
private:
    string ten;
    double soDu;

public:
    // Constructor
    TaiKhoan(string t, double sd) {
        ten = t;
        soDu = sd;
    }

    // Setter
    void napTien(double soTien) {
        if (soTien > 0) {
            soDu += soTien;
        }
    }

    void rutTien(double soTien) {
        if (soTien > 0 && soTien <= soDu) {
            soDu -= soTien;
        } else {
            cout << "Khong hop le!" << endl;
        }
    }

    // Getter
    double getSoDu() {
        return soDu;
    }

    string getTen() {
        return ten;
    }
};

int main() {
    TaiKhoan tk("Nhiên", 1000);

    tk.napTien(500);
    tk.rutTien(300);

    cout << "Chu tai khoan: " << tk.getTen() << endl;
    cout << "So du: " << tk.getSoDu() << endl;

    return 0;
}