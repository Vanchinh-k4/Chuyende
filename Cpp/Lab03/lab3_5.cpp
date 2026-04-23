#include <iostream>
using namespace std;

class Airplane {
private:
    int fuel; // chi duoc truy cap ben trong class

public:
    void setFuel(int f) {
        fuel = f;
    }

    int getFuel() {
        return fuel;
    }
};

int main() {
    Airplane plane;

    plane.setFuel(500);

    cout << "Nhien lieu: " << plane.getFuel() << " lit\n";

    return 0;
}