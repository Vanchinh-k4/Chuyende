#include <iostream>
using namespace std;

class Animal {
public:
    virtual void sound() {
        cout << "Dong Vat Noi\n";
    }
};

class Dog : public Animal {
public:
    void sound() override {
        cout << "Cho Sua\n";
    }
};

int main() {
    Animal* a;
    Dog d;
    a = &d;

    a->sound(); // Gọi phương thức sound() của Dog thông qua con trỏ Animal
}