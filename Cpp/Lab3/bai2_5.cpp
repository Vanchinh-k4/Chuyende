#include <iostream>
using namespace std;

class TaiKhoan {
private:
    double soDu; 
public:
    TaiKhoan(double s) : soDu(s) {}
    void nap(double tien) { if (tien > 0) soDu += tien; }
    bool rut(double tien) {
        if (tien > 0 && tien <= soDu) { soDu -= tien; return true; }
        return false;
    }
    double laySoDu() { return soDu; }
};

int main() {
    TaiKhoan tk(1000);
    tk.nap(500);
    tk.rut(300);
    cout << "So du: " << tk.laySoDu() << endl;
    return 0;
}
