#include <iostream>
using namespace std;

class Car {
public:
    void startCar() {
        cout << "Xe dang khoi dong..." << endl;
        runEngine();
    }

private:
    void runEngine() {
        cout << "Dong co dang chay!" << endl;
    }
};

int main() {
    Car c;
    c.startCar();

    return 0;
}
