#include <iostream>
using namespace std;

class TaiKhoan {
private:
    double soDu;                 

public:
    string tenChuTK;

    TaiKhoan(string ten, double sod) : tenChuTK(ten), soDu(sod) {}

    void napTien(double soTien) {
        if (soTien > 0) soDu += soTien;
    }

    void rutTien(double soTien) {
        if (soTien > 0 && soTien <= soDu) 
            soDu -= soTien;
        else 
            cout << "Khong du so du!\n";
    }

    double laySoDu() const { return soDu; }   
};

int main() {
    TaiKhoan tk("Nguyen Van A", 1000000);
    tk.napTien(500000);
    tk.rutTien(300000);
    cout << "So du hien tai: " << tk.laySoDu() << endl;
    return 0;
}