#include <iostream>
using namespace std;

class Airplane {
public:
    virtual void sound() {
        cout << "Am thanh may bay thong thuong\n";
    }
};

class Helicopter : public Airplane {
public:
    void sound() override {
        cout << "Truc thang phat ra am thanh canh quat\n";
    }
};

int main() {
    Airplane* plane;

    Helicopter heli;
    plane = &heli;

    plane->sound();

    return 0;
}