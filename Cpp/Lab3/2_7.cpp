#include <iostream>
using namespace std;

class Cha {
private:
    int a; // chỉ dùng trong class

protected:
    int b; // dùng trong class + class con

public:
    int c; // dùng mọi nơi

    Cha() {
        a = 1;
        b = 2;
        c = 3;
    }

    void hienThiTrongClass() {
        cout << "Trong class: a=" << a << ", b=" << b << ", c=" << c << endl;
    }
};

// Class con kế thừa
class Con : public Cha {
public:
    void hienThiTrongClassCon() {
        // cout << a; // lỗi (private không truy cập được)
        cout << "Trong class con: b=" << b << ", c=" << c << endl;
    }
};

int main() {
    Cha obj;
    obj.hienThiTrongClass();

    cout << "Ngoai class: c=" << obj.c << endl;

    // cout << obj.a; // lỗi (private)
    // cout << obj.b; // lỗi (protected)

    Con c;
    c.hienThiTrongClassCon();

    return 0;
}