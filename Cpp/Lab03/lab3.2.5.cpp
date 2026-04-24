#include <iostream>
using namespace std;

class Computer {
public:
    virtual void task() { cout << "Dang xu ly..." << endl; }
};

class GamingPC : public Computer {
public:
    void task() override { cout << "Dang xu ly do hoa Game..." << endl; }
};

class OfficePC : public Computer {
public:
    void task() override { cout << "Dang xu ly file Excel..." << endl; }
};

int main() {
    Computer* c1 = new GamingPC();
    Computer* c2 = new OfficePC();
    c1->task();
    c2->task();
    delete c1; delete c2;
    return 0;
}