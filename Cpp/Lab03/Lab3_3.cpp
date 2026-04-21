#include <iostream>
using namespace std;

// Class cha (Base class)
class DongVat {
protected:
    string ten;

public:
    DongVat(string t) {
        ten = t;
    }

    void an() {
        cout << ten << " dang an..." << endl;
    }
};

// Class con (Derived class)
class Cho : public DongVat {
public:
    Cho(string t) : DongVat(t) {}

    void sua() {
        cout << ten << " sua: Gau gau!" << endl;
    }
};

class Meo : public DongVat {
public:
    Meo(string t) : DongVat(t) {}

    void keu() {
        cout << ten << " keu: Meo meo!" << endl;
    }
};

int main() {
    Cho c("Cho Vang");
    Meo m("Meo Den");

    c.an();
    m.an();

    c.sua();
    m.keu();

    return 0;
}