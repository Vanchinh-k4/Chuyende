#include <iostream>
using namespace std;

// Class cha
class DongVat {
public:
    // Hàm ảo
    virtual void keu() {
        cout << "Dong vat phat ra am thanh..." << endl;
    }
};

// Class con
class Cho : public DongVat {
public:
    void keu() {
        cout << "Cho sua: Gau gau!" << endl;
    }
};

class Meo : public DongVat {
public:
    void keu() {
        cout << "Meo keu: Meo meo!" << endl;
    }
};

int main() {
    DongVat* dv;

    Cho c;
    Meo m;

    dv = &c;
    dv->keu();

    dv = &m;
    dv->keu();

    return 0;
}