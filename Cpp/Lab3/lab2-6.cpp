#include <iostream>
using namespace std;

class Animal {
protected:
    string name;

public:
    Animal(string n) { name = n; }
    virtual void speak() {
        cout << "Animal sound\n";
    }
};

class Dog : public Animal {
public:
    Dog(string n) : Animal(n) {}
    void speak() override {
        cout << name << " sua\n";
    }
};

class Cat : public Animal {
public:
    Cat(string n) : Animal(n) {}
    void speak() override {
        cout << name << " meo\n";
    }
};

int main() {
    Animal* a1 = new Dog("Van Thien");
    Animal* a2 = new Cat("Mica");

    a1->speak();
    a2->speak();

    delete a1;
    delete a2;
}