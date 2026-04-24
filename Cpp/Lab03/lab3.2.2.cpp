#include <iostream>
using namespace std;

class Device {
public:
    virtual void boot() = 0; // Ham thuan ao
};

class Laptop : public Device {
public:
    void boot() override {
        cout << "Laptop dang khoi dong nhanh bang SSD..." << endl;
    }
};

int main() {
    Laptop myLap;
    myLap.boot();
    return 0;
}