#include <iostream>
using namespace std;

class Base {
private:
    int privateVar;

protected:
    int protectedVar;

public:
    int publicVar;

    void setValues() {
        privateVar = 1;
        protectedVar = 2;
        publicVar = 3;
    }

    void showValues() {
        cout << "Inside class:" << endl;
        cout << "Private: " << privateVar << endl;
        cout << "Protected: " << protectedVar << endl;
        cout << "Public: " << publicVar << endl;
    }
};

class Derived : public Base {
public:
    void accessProtected() {

        protectedVar = 20; 
        publicVar = 30; 

        cout << "Inside derived class:" << endl;
        cout << "Protected: " << protectedVar << endl;
        cout << "Public: " << publicVar << endl;
    }
};

int main() {
    Base obj;
    obj.setValues();
    obj.showValues();

    obj.publicVar = 5;     

    cout << "Outside class:" << endl;
    cout << "Public: " << obj.publicVar << endl;

    Derived d;
    d.setValues();
    d.accessProtected();

    return 0;
}