#include <iostream>
using namespace std;

// Abstraction + Encapsulation
class DongVat
{
protected:
  string ten;

public:
  DongVat(string t)
  {
    ten = t;
  }

  virtual void keu() = 0; // Abstraction (hàm ảo thuần)
};

// Inheritance + Polymorphism
class Cho : public DongVat
{
public:
  Cho(string t) : DongVat(t) {}

  void keu() override
  {
    cout << ten << " sua gau gau" << endl;
  }
};

class Meo : public DongVat
{
public:
  Meo(string t) : DongVat(t) {}

  void keu() override
  {
    cout << ten << " keu meo meo" << endl;
  }
};

int main()
{
  DongVat *dv1 = new Cho("Cho A");
  DongVat *dv2 = new Meo("Meo B");

  dv1->keu(); // đa hình
  dv2->keu();

  delete dv1;
  delete dv2;
}