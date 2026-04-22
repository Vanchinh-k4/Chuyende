#include <iostream>
using namespace std;

class Base {
private:
    int privateVar = 10;   // Chỉ truy cập được bên trong class Base
protected:
    int protectedVar = 20; // Truy cập trong Base và class kế thừa
public:
    int publicVar = 30;    // Truy cập từ bất kỳ đâu
    
    void showPrivate() {
        cout << "Private: " << privateVar << endl; // OK
    }
};

class Derived : public Base {
public:
    void show() {
        // cout << privateVar; // Lỗi: không thể truy cập private từ lớp con
        cout << "Protected: " << protectedVar << endl; // OK
        cout << "Public: " << publicVar << endl;       // OK
    }
};

int main() {
    Base b;
    // cout << b.privateVar; // Lỗi
    // cout << b.protectedVar; // Lỗi
    cout << "Public from main: " << b.publicVar << endl;
    b.showPrivate();
    
    Derived d;
    d.show();
    // d.protectedVar; // Lỗi (protected không truy cập từ main)
    return 0;
}
