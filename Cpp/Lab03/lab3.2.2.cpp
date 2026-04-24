#include <iostream>
using namespace std;

class Animal {
public:
    virtual void sound() = 0;
    virtual void move() = 0;
};

class Cho : public Animal {
public:
    void sound() {
        cout << "Cho sua" << endl;
    }
    void move() {
        cout << "Cho chay" << endl;
    }
};

class Chim : public Animal {
public:
    void sound() {
        cout << "Chim hot" << endl;
    }
    void move() {
        cout << "Chim bay" << endl;
    }
};

int main() {
    Animal* a1 = new Cho();
    Animal* a2 = new Chim();

    a1->sound();
    a1->move();

    a2->sound();
    a2->move();

    delete a1;
    delete a2;

    return 0;
}