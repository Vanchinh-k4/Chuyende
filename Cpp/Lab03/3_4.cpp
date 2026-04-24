#include <iostream>
using namespace std;

class Animal {
public:
    virtual void sound() {
        cout << "Dong vat phat ra am thanh." << endl;
    }
};

class Dog : public Animal {
public:
    void sound() override {
        cout << "Cho sua: Gau gau!" << endl;
    }
};

class Cat : public Animal {
public:
    void sound() override {
        cout << "Meo keu: Meo meo!" << endl;
    }
};

int main() {
    Animal* a1 = new Dog();
    Animal* a2 = new Cat();

    a1->sound();
    a2->sound();

    delete a1;
    delete a2;
    return 0;
}