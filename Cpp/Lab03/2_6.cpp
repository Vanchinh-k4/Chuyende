#include <iostream>
using namespace std;

// Abstraction + Encapsulation
class DongVat {
protected:
    string ten;

public:
    DongVat(string t) {
        ten = t;
    }

    virtual void keu() { // Polymorphism
        cout << "Dong vat keu" << endl;
    }
};

// Inheritance
class Meo : public DongVat {
public:
    Meo(string t) : DongVat(t) {}

    void keu() {
        cout << ten << " keu meo meo" << endl;
    }
};

int main() {
    DongVat* dv;
    Meo m("Meo Mun");

    dv = &m;
    dv->keu();

    return 0;
}