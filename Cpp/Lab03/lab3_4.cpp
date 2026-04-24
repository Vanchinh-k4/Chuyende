#include <iostream>
using namespace std;

class DongVat
{
public:
  virtual void keu()
  {
    cout << "Dong vat keu" << endl;
  }
};

class Meo : public DongVat
{
public:
  void keu() override
  {
    cout << "Meo keu meo meo" << endl;
  }
};

int main()
{
  DongVat *dv;
  Meo m;

  dv = &m;
  dv->keu(); // gọi hàm của Meo
}