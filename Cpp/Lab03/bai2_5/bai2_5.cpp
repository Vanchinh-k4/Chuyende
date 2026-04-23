#include <iostream>
#include <string>
using namespace std;

// Class
class Sinhvien
{
private:
    // Attributes
    string msv, ten, lop;
    double gpa = 0.0;

public:
    // setter
void setThongTinSV(string m, string t, string l, double g)
    {
        msv = m;
        ten = t;
        lop = l;
        
        // Cửa an ninh: Chỉ cho phép điểm GPA hợp lệ lọt vào biến private
        if (g >= 0.0 && g <= 4.0)
        {
            gpa = g;
        }
        else
        {
            cout << ">> Loi: Diem GPA cua " << t << " khong hop le! He thong tu dong huy diem." << endl;
            gpa = 0.0; 
        }
    }

    // getter
    string getTen()
    {
        return ten;
    }

    // Methods
    void thongTinSV()
    {
        cout << "\n===== Thong tin sinh vien =====" << endl;
        cout << "Ho va Ten: " << ten << endl;
        cout << "Ma sinh vien: " << msv << endl;
        cout << "Lop sinh hoat: " << lop << endl;
        cout << "GPA tich luy: " << gpa << endl;
    }

    void xetHocBong()
    {
        if (gpa >= 3.6)
        {
            cout << "Chuc mung sinh vien " << ten << " dat hoc bong xuat sac." << endl;
        }
        else
        {
            cout << "Sinh vien " << ten << " chua dat hoc bong. Can co gang hon." << endl;
        }
        cout << "_______________" << endl;
    }
};

int main()
{
    // Object 1
    Sinhvien sv1;
    sv1.setThongTinSV("22IT001", "Nguyen Van A", "22IR", 3.6);
    // Object 2
    Sinhvien sv2;
    sv2.setThongTinSV("22IT002", "Tran Thi B", "23IR", 3.5);

    // Object 3
    Sinhvien sv3;
    sv3.setThongTinSV("22IT003", "Le Van C", "23IR", 5);

    sv1.thongTinSV();
    sv1.xetHocBong();

    sv2.thongTinSV();
    sv2.xetHocBong();
    
    sv3.thongTinSV();
    sv3.xetHocBong();

    cout << "\n>> He thong da xu ly ho so cua: " << sv1.getTen() << ", " 
         << sv2.getTen() << ", " << sv3.getTen() << "." << endl;
}
