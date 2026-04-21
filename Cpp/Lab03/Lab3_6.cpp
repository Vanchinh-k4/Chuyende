#include <iostream>
using namespace std;

// ====== Abstract class ======
class PhuongTien {
private:
    string hangXe;

public:
    // Constructor
    PhuongTien(string hang) {
        hangXe = hang;
    }

    // Getter
    string getHangXe() {
        return hangXe;
    }

    // Setter
    void setHangXe(string hang) {
        hangXe = hang;
    }

    virtual void diChuyen() = 0;
};

class XeMay : public PhuongTien {
public:
    XeMay(string hang) : PhuongTien(hang) {}

    void diChuyen() override {
        cout << "Xe may " << getHangXe() << " dang chay tren duong..." << endl;
    }
};

class OTo : public PhuongTien {
public:
    OTo(string hang) : PhuongTien(hang) {}

    // Override → ĐA HÌNH
    void diChuyen() override {
        cout << "O to " << getHangXe() << " dang chay tren cao toc..." << endl;
    }
};

// ====== MAIN ======
int main() {
    PhuongTien* pt;

    XeMay xm("Honda");
    OTo ot("Toyota");

    pt = &xm;
    pt->diChuyen();
    pt = &ot;
    pt->diChuyen();

    return 0;
}