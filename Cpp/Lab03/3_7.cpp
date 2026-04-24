#include <iostream>
using namespace std;

class Base {
public:
    int publicValue = 10;

protected:
    int protectedValue = 20;

private:
    int privateValue = 30;

public:
    void showInsideClass() {
        cout << "Trong lop Base: public = " << publicValue
             << ", protected = " << protectedValue
             << ", private = " << privateValue << endl;
    }
};

class Derived : public Base {
public:
    void showInDerived() {
        cout << "Trong lop Derived: public = " << publicValue
             << ", protected = " << protectedValue << endl;

        // privateValue khong truy cap duoc trong lop dan xuat
        // cout << privateValue << endl; // loi
    }
};

int main() {
    Base b;
    Derived d;

    b.showInsideClass();
    d.showInDerived();

    cout << "Truy cap tu ben ngoai lop: public = " << b.publicValue << endl;

    return 0;
}
