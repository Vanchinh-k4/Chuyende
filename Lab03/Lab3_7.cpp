#include <iostream>
using namespace std;

class Cha {
public:
    int a = 1;        // public

protected:
    int b = 2;        // protected

private:
    int c = 3;        // private

public:
    void hienThi() {
        cout << "Trong class Cha: " << a << " " << b << " " << c << endl;
    }
};

// Lớp con kế thừa
class Con : public Cha {
public:
    void truyCap() {
        cout << "Trong class Con: " << endl;

        cout << a << endl; // OK (public)
        cout << b << endl; // OK (protected)

        // cout << c << endl;  // Lỗi (private không truy cập được)
    }
};

int main() {
    Cha obj;
    obj.hienThi();

    cout << "\nNgoai class:\n";
    cout << obj.a << endl; // OK

    // cout << obj.b << endl;  // Lỗi (protected)
    // cout << obj.c << endl;  // Lỗi (private)

    cout << "\nTrong lop con:\n";
    Con c;
    c.truyCap();

    return 0;
}