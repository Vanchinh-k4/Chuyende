#include <iostream>
using namespace std;

// Class cha
class HangXe {
public:
    void thongTinChung() {
        cout << "Day la mot hang xe o to" << endl;
    }
};

// Class con kế thừa
class Toyota : public HangXe {
public:
    void gioiThieu() {
        cout << "Hang xe Toyota - chat luong on dinh" << endl;
    }
};

// Class con kế thừa
class Honda : public HangXe {
public:
    void gioiThieu() {
        cout << "Hang xe Honda - ben bi, tiet kiem nhien lieu" << endl;
    }
};

int main() {
    Toyota t;
    Honda h;

    t.thongTinChung();
    t.gioiThieu();

    h.thongTinChung();
    h.gioiThieu();

    return 0;
}
