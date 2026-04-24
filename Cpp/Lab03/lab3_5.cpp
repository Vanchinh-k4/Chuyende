#include <iostream>
using namespace std;

class TaiKhoan
{
private:
  double soDu;

public:
  void napTien(double tien)
  {
    soDu += tien;
  }

  double laySoDu()
  {
    return soDu;
  }
};

int main()
{
  TaiKhoan tk;
  tk.napTien(1000);
  cout << tk.laySoDu();
}