#include <iostream>
using namespace std;

class TaiKhoanNganHang {
private:
    string soTaiKhoan;
    double soDu;
    string pin;  

public:
    TaiKhoanNganHang(string stk, string maPin, double tien) 
        : soTaiKhoan(stk), pin(maPin), soDu(tien) {}
    
    // Phương thức công khai để tương tác với dữ liệu private
    bool napTien(double tien) {
        if (tien > 0) {
            soDu += tien;
            return true;
        }
        return false;
    }
    
    bool rutTien(double tien, string maPin) {
        if (maPin == pin && tien > 0 && tien <= soDu) {
            soDu -= tien;
            return true;
        }
        return false;
    }
    
    double xemSoDu(string maPin) {
        if (maPin == pin)
            return soDu;
        else
            return -1; // không hợp lệ
    }
};

int main() {
    TaiKhoanNganHang tk("123456", "1234", 1000000);
    tk.napTien(500000);
    if (tk.rutTien(200000, "1234"))
        cout << "Rut tien thanh cong!" << endl;
    
    double du = tk.xemSoDu("1234");
    if (du != -1)
        cout << "So du: " << du << endl;
    else
        cout << "Sai ma PIN!" << endl;
    
    return 0;
}
