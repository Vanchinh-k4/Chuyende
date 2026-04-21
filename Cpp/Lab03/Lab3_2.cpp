#include <iostream>
using namespace std;

class MayATM {
private:
    double soDu; // ẩn bên trong

public:
    MayATM(double sd) {
        soDu = sd;
    }

    void rutTien(double soTien) {
        if (soTien <= soDu) {
            soDu -= soTien;
            cout << "Rut tien thanh cong!" << endl;
        } else {
            cout << "Khong du tien!" << endl;
        }
    }

    void xemSoDu() {
        cout << "So du hien tai: " << soDu << endl;
    }
};

int main() {
    MayATM atm(1000);

    atm.xemSoDu();
    atm.rutTien(300);
    atm.xemSoDu();

    return 0;
}