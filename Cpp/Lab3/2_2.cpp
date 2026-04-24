#include <iostream>
using namespace std;

// Class trừu tượng
class DongVat {
public:
    // hàm thuần ảo
    virtual void keu() = 0;

    void gioiThieu() {
        cout << "Toi la dong vat" << endl;
    }
};

// Class kế thừa
class Cho : public DongVat {
public:
    void keu() {
        cout << "Gau gau" << endl;
    }
};

class Meo : public DongVat {
public:
    void keu() {
        cout << "Meo meo" << endl;
    }
};

int main() {
    DongVat* dv1;
    DongVat* dv2;

    Cho c;
    Meo m;

    dv1 = &c;
    dv2 = &m;

    dv1->gioiThieu();
    dv1->keu();

    dv2->gioiThieu();
    dv2->keu();

    return 0;
}