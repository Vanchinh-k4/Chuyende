// 2.7
#include <iostream>
using namespace std;

class Animal {
public:
    string publicName;

protected:
    string protectedType;

private:
    int privateAge;

public:
    Animal() {
        publicName = "SucVat";
        protectedType = "SVCoVU";
        privateAge = 5;
    }

    void show() {
        cout << publicName << " " << protectedType << " " << privateAge << endl;
    }
};

class Dog : public Animal {
public:
    void access() {
        cout << publicName << endl;
        cout << protectedType << endl;
    }
};

int main() {
    Animal a;
    a.show();

    Dog d;
    d.access();
}