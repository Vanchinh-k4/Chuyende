#include <iostream>
using namespace std;

class Animal {
public:
    void eat() {
        cout << "Suc Vat An\n";
    }
};

class Dog : public Animal {
public:
    void bark() {
        cout << "Cho Sua\n";
    }
};

int main() {
    Dog d;
    d.eat();   // kế thừa phương thức eat() từ class Animal
    d.bark();
}