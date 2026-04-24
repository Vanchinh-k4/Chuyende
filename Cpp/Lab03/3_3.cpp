#include <iostream>
using namespace std;

class Animal {
public:
    void eat() {
        cout << "Dong vat dang an." << endl;
    }
};

class Dog : public Animal {
public:
    void bark() {
        cout << "Cho dang sua: Gau gau!" << endl;
    }
};

int main() {
    Dog d;
    d.eat();   // ke thua tu Animal
    d.bark();  // ham rieng cua Dog

    return 0;
}