#include <iostream>
using namespace std;

class HinhHoc{
    public:
    virtual double dienTich() = 0;
};

class HinhTron : public HinhHoc {
    double r;
public:
    HinhTron(double banKinh) : r(banKinh) {}
        double dienTich() override {
            return 3.14 * r * r;
        };
};

int main() {
    HinhHoc * h = new HinhTron(5);
    cout << "Dien tich: " << h->dienTich() << endl;
    delete h;
    return 0;
}