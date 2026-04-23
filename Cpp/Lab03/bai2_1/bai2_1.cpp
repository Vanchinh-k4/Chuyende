#include <iostream>
#include <string>
using namespace std;

class Sinhvien
{
public:
    // Attributes
    string msv, ten, lop;

    // Methods
    void thongTinSV()
    {
        cout << "\n===== Thong tin sinh vien =====" << endl;
        cout << "Ho va Ten: " << ten << endl;
        cout << "Ma sinh vien: " << msv << endl;
        cout << "Lop sinh hoat: " << lop << endl;
        cout << "_______________" << endl;
    }
};

int main()
{
    // Object 1
    Sinhvien sv1;
    sv1.ten = "Nguyen Van A";
    sv1.msv = "22IT001";
    sv1.lop = "22IR";

    // Object 2
    Sinhvien sv2;
    sv2.ten = "Tran Thi B";
    sv2.msv = "22IT002";
    sv2.lop = "23IR";

    sv1.thongTinSV();
    sv2.thongTinSV();

    return 0;
}