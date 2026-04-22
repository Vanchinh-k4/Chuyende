#include <iostream>
using namespace std;

// Class trừu tượng
class DongVat {
public:
    virtual void tiengKeu() = 0; // pure virtual function -> abstraction
};

class Cho : public DongVat {
public:
    void tiengKeu() override {
        cout << "Gau gau!" << endl;
    }
};

class Meo : public DongVat {
public:
    void tiengKeu() override {
        cout << "Meo meo!" << endl;
    }
};

int main() {
    // Không thể tạo object từ class trừu tượng DongVat
    // DongVat dv; // Lỗi
    
    Cho c;
    Meo m;
    c.tiengKeu();  
    m.tiengKeu();
    return 0;
}
