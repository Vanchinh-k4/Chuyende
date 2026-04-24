#include <iostream>
using namespace std;

// Trừu tượng
class HangXe {
public:
    virtual void gioiThieu() = 0;
};

// Kế thừa và đóng gói
class Toyota : public HangXe {
private:
    string ten;
public:
    Toyota(string t) { ten = t; }

    void gioiThieu() override {
        cout << "Toyota: " << ten << endl;
    }
};

class Honda : public HangXe {
private:
    string ten;
public:
    Honda(string t) { ten = t; }

    void gioiThieu() override {
        cout << "Honda: " << ten << endl;
    }
};

int main() {
    // Đa hình
    HangXe* a = new Toyota("Camry");
    HangXe* b = new Honda("Civic");

    a->gioiThieu();
    b->gioiThieu();

    delete a;
    delete b;

    return 0;
}
