#include <iostream>
using namespace std;

class Animal {
public:
    void sound() {
        cout << "Dong vat phat ra am thanh" << endl;
    }
};

class Dog : public Animal {
public:
    void bark() {
        cout << "Cho sua: Gau Gau!" << endl;
    }
};

int main() {
    Dog d;
    d.sound();
    d.bark();

    return 0;
}