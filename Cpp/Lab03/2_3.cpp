#include <iostream>
using namespace std;

class DongVat {
public:
    void an() {
        cout << "Dong vat dang an" << endl;
    }
};

class Cho : public DongVat {
public:
    void sua() {
        cout << "Cho sua gau gau" << endl;
    }
};

int main() {
    Cho c;
    c.an();   // kế thừa
    c.sua();
    return 0;
}