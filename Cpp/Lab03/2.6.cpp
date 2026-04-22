#include <iostream>
#include <string>
using namespace std;

// 1. Trừu tượng: lớp trừu tượng PhuongTien
class PhuongTien {
protected:
    string ten;
    double tocDoToiDa;
public:
    PhuongTien(string t, double td) : ten(t), tocDoToiDa(td) {}
    virtual void diChuyen() = 0;  // pure virtual
    virtual void hienThi() {
        cout << "Ten: " << ten << ", Toc do toi da: " << tocDoToiDa << endl;
    }
    virtual ~PhuongTien() {}
};

// 2. Kế thừa: XeHoi kế thừa PhuongTien
class XeHoi : public PhuongTien {
private:   // 3. Đóng gói: dữ liệu private
    int soChoNgoi;
public:
    XeHoi(string t, double td, int cho) : PhuongTien(t, td), soChoNgoi(cho) {}
    void diChuyen() override {
        cout << "Xe hoi " << ten << " dang chay tren duong." << endl;
    }
    void hienThi() override {
        PhuongTien::hienThi();
        cout << "So cho ngoi: " << soChoNgoi << endl;
    }
};

class XeDap : public PhuongTien {
private:
    bool coGio;
public:
    XeDap(string t, double td, bool gio) : PhuongTien(t, td), coGio(gio) {}
    void diChuyen() override {
        cout << "Xe dap " << ten << " dang dap." << endl;
    }
};

// 4. Đa hình: hàm sử dụng con trỏ lớp cha
void testDiChuyen(PhuongTien* pt) {
    pt->diChuyen();
}

int main() {
    XeHoi oto("Toyota", 180, 5);
    XeDap xeDap("Giant", 30, true);
    
    testDiChuyen(&oto);
    testDiChuyen(&xeDap);
    
    oto.hienThi();
    xeDap.hienThi();
    
    return 0;
}
