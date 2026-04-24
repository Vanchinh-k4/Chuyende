#include <iostream>
#include <string>
using namespace std;

class Base { public: virtual void run() = 0; }; // Truu tuong

class Desktop : public Base { // Ke thua
private: int ram = 16; // Dong goi
public:
    void run() override { // Da hinh
        cout << "Desktop chay voi " << ram << "GB RAM." << endl;
    }
};

int main() {
    Base* b = new Desktop();
    b->run();
    delete b;
    return 0;
}