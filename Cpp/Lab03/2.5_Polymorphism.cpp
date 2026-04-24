#include <iostream>
using namespace std;

class Hinh {
public:
    virtual void ve() { cout << "Ve hinh chung\n"; }
    virtual ~Hinh() {}
};

class HinhVuong : public Hinh {
public:
    void ve() override { cout << "Ve hinh vuong □\n"; }
};

class HinhTron : public Hinh {
public:
    void ve() override { cout << "Ve hinh tron ○\n"; }
};

int main() {
    Hinh* h1 = new HinhVuong();
    Hinh* h2 = new HinhTron();

    h1->ve();
    h2->ve();

    delete h1;
    delete h2;
    return 0;
}