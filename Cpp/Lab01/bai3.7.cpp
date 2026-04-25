#include <iostream>
using namespace std;

class Parent {
public:
    int publicVar = 10;

protected:
    int protectedVar = 20;

private:
    int privateVar = 30;

public:
    void showPrivate() {
        cout << "Private: " << privateVar << endl;
    }
};

class Child : public Parent {
public:
    void showProtected() {
        cout << "Protected: " << protectedVar << endl;
    }
};

int main() {
    Child c;

    // Truy cập public
    cout << "Public: " << c.publicVar << endl;

    // Truy cập protected thông qua hàm
    c.showProtected();

    // Truy cập private thông qua hàm
    c.showPrivate();

    return 0;
}