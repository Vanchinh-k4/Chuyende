#include <iostream>
using namespace std;

class MayATM {
public:
    void ruTien() {
        kiemTraSoDu();
        cout << "Da rut tien!" << endl;
    }

private:
    void kiemTraSoDu() {
        cout << "Kiem tra.." << endl;
    }
};

int main() {
    MayATM atm;
    atm.ruTien();
}
