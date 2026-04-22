#include <iostream>
using namespace std;

class Hinh {
public:
    virtual double dienTich() = 0; // pure virtual
};

class HinhTron : public Hinh {
private:
    double banKinh;
public:
    HinhTron(double r) : banKinh(r) {}
    double dienTich() override {
        return 3.14159 * banKinh * banKinh;
    }
};

class HinhVuong : public Hinh {
private:
    double canh;
public:
    HinhVuong(double a) : canh(a) {}
    double dienTich() override {
        return canh * canh;
    }
};

int main() {
    Hinh* h1 = new HinhTron(5);
    Hinh* h2 = new HinhVuong(4);
    
    cout << "Dien tich hinh tron: " << h1->dienTich() << endl;
    cout << "Dien tich hinh vuong: " << h2->dienTich() << endl;
    
    delete h1;
    delete h2;
    return 0;
}
