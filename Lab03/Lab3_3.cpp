#include <iostream>
using namespace std;

class DongVat {
public:
    void an() {
        cout << "Dong vat dang an" << endl;
    }
    void ngu() {
        cout<< "Dong vat dang ngu" << endl;
    }
};

class Cho : public DongVat {
public:
    void sua() {
        cout << "Meo dang sua" << endl;
    }
};

int main() {
    Cho c;
    c.an();
    c.ngu();
    c.sua();
}
