#include <iostream>
using namespace std;

class TaiKhoan {
private:
    int soDu;

public:
    void napTien(int tien) {
        soDu += tien;
    }

    int laySoDu() {
        return soDu;
    }
};

int main() {
    TaiKhoan tk;
    tk.napTien(1000);
    cout << "So du: " << tk.laySoDu();
    return 0;
}