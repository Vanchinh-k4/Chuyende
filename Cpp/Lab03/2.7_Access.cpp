#include <iostream>
using namespace std;

class Base {
public:
    int publicVar = 1;
protected:
    int protectedVar = 2;
private:
    int privateVar = 3;

public:
    void show() {
        cout << "privateVar = " << privateVar << " (truy cap ben trong lop)\n";
    }
};

class Derived : public Base {
public:
    void showProtected() {
        cout << "protectedVar = " << protectedVar << " (lop con truy cap duoc)\n";
    }
};

int main() {
    Base b;
    cout << "publicVar = " << b.publicVar << endl;
    b.show();

    Derived d;
    d.showProtected();
    return 0;
}