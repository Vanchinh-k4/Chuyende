#include <iostream>
#include <string>
using namespace std;

class Sinhvien
{
protected:
    string msv, ten, lop;
    int soTinChi;

public:
    void setThongTinSV(string t, string m, string l, int tc)
    {
        ten = t;
        msv = m;
        lop = l;
        soTinChi = tc;
    }

    void thongTinSV()
    {
        cout << "\n===== Thong tin sinh vien =====" << endl;
        cout << "Ho va Ten: " << ten << endl;
        cout << "Ma sinh vien: " << msv << endl;
        cout << "Lop sinh hoat: " << lop << endl;
        cout << "So tin chi dang ky: " << soTinChi << endl;
    }

    virtual long long hocPhi() = 0;
};

class heCuNhan : public Sinhvien
{
public:
    long long hocPhi()
    {
        return soTinChi * 556900;
    }
};

class heKySu : public Sinhvien
{
public:
    long long hocPhi()
    {
        return soTinChi * 497800;
    }
};

int main()
{
    // Object 1
    heCuNhan sv1;
    sv1.setThongTinSV("Nguyen Van A", "22IT001", "22IR", 18);
    sv1.thongTinSV();
    cout << "Hoc phi phai nop: " << sv1.hocPhi() << " VND\n"
         << endl;
    cout << "_______________" << endl;

    // Object 2
    heKySu sv2;
    sv2.setThongTinSV("Tran Thi B", "22IT002", "23IR", 20);
    sv2.thongTinSV();

    cout << "Hoc phi phai nop: " << sv2.hocPhi() << " VND\n"
         << endl;
    cout << "_______________" << endl;

    return 0;
}