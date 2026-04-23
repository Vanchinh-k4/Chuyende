#include <iostream>
using namespace std;

class Airplane {
private:
    void checkEngine() {
        cout << "Kiem tra dong co...\n";
    }

public:
    void startFlight() {
        checkEngine();
        cout << "May bay cat canh!\n";
    }
};

int main() {
    Airplane plane;
    plane.startFlight();

    return 0;
}