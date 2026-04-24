#include <iostream>
using namespace std;

// Class cha
class HangXe {
public:
    virtual void gioiThieu() {
        cout << "Day la mot hang xe chung" << endl;
    }
};

class Toyota : public HangXe {
public:
    void gioiThieu() override {
        cout << "Toyota - ben bi, pho bien" << endl;
    }
};

class Honda : public HangXe {
public:
    void gioiThieu() override {
        cout << "Honda - tiet kiem nhien lieu" << endl;
    }
};

int main() {
    HangXe* xe1 = new Toyota();
    HangXe* xe2 = new Honda();

    xe1->gioiThieu();
    xe2->gioiThieu();

    delete xe1;
    delete xe2;

    return 0;
}
