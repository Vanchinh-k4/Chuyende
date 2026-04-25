#include <iostream>
using namespace std;

class Animal {
public:
    virtual void sound() {
        cout << "Dong vat keu..." << endl;
    }
};

class Cat : public Animal {
public:
    void sound() override {
        cout << "Meo meo!" << endl;
    }
};

int main() {
    Animal* a;
    Cat c;

    a = &c;
    a->sound();

    return 0;
}