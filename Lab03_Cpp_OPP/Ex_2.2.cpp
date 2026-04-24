#include <iostream>
using namespace std;

// Class
class HangXe {
public:
    virtual void gioiThieu() = 0;
};

// Các hãng cụ thể
class Toyota : public HangXe {
public:
    void gioiThieu() {
        cout << "Day la hang xe Toyota" << endl;
    }
};

class Honda : public HangXe {
public:
    void gioiThieu() {
        cout << "Day la hang xe Honda" << endl;
    }
};

int main() {
    HangXe* h1 = new Toyota();
    HangXe* h2 = new Honda();

    h1->gioiThieu();
    h2->gioiThieu();

    delete h1;
    delete h2;

    return 0;
}
