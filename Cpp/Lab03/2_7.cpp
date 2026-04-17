#include <iostream>
using namespace std;

class Demo {
private:
    int a;

protected:
    int b;

public:
    int c;

    void setData() {
        a = 1;
        b = 2;
        c = 3;
    }

    void show() {
        cout << a << " " << b << " " << c << endl;
    }
};

class Test : public Demo {
public:
    void hienThi() {
        // cout << a; // lỗi (private)
        cout << b << " " << c << endl; // OK
    }
};

int main() {
    Demo d;
    d.setData();
    d.show();

    Test t;
    t.hienThi();

    return 0;
}