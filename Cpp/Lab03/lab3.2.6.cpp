#include <iostream>
using namespace std;

class Animal {
private:
    string name;

public:
    void setName(string n) {
        name = n;
    }

    string getName() {
        return name;
    }

    virtual void sound() = 0;
};

class Dog : public Animal {
public:
    void sound() {
        cout << getName() << " sua" << endl;
    }
};

class Cat : public Animal {
public:
    void sound() {
        cout << getName() << " meo" << endl;
    }
};

int main() {
    Animal* a1;
    Animal* a2;

    Dog d;
    Cat c;

    d.setName("Cho");
    c.setName("Meo");

    a1 = &d;
    a2 = &c;

    a1->sound();
    a2->sound();

    return 0;
}