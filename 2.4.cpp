#include <iostream>
using namespace std;

class Animal {
public:
    virtual void makeID() { cout << "Tieng keu dong vat" << endl; } // Hàm ảo
};

class Cat : public Animal {
public:
    void makeID() override { cout << "Meo meo!" << endl; }
};

class Dog : public Animal {
public:
    void makeID() override { cout << "Gau gau!" << endl; }
};

int main() {
    Animal* a1 = new Cat();
    Animal* a2 = new Dog();

    a1->makeID(); // Output: Meo meo!
    a2->makeID(); // Output: Gau gau!

    delete a1; delete a2;
    return 0;
}