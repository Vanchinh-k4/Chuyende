#include <iostream>
using namespace std;

class Cha {
public:
    int pub = 1;  
protected:
    int pro = 2;   
private:
    int pri = 3;  

public:
    void hienThiTrongLopCha() {
        cout << "Trong Cha: pub=" << pub
             << ", pro=" << pro
             << ", pri=" << pri << endl;
    }
};

class Con : public Cha {
public:
    void hienThiTrongLopCon() {
        cout << "Trong Con: pub=" << pub
             << ", pro=" << pro << endl;
    }
};

int main() {
    Cha a;
    a.hienThiTrongLopCha();
    cout << "Ngoai lop, truy cap public: " << a.pub << endl;
    Con b;
    b.hienThiTrongLopCon();
    cout << "Ngoai lop, doi tuong Con van truy cap public: " << b.pub << endl;

    return 0;
}
