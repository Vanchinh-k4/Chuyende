#include <iostream>
using namespace std;

// Class
class Airplane {
public:
    string name;
    int speed;

    void fly() {
        cout << name << " dang bay voi toc do " << speed << " km/h\n";
    }
};

int main() {
    // Object
    Airplane plane1;
    plane1.name = "Boeing 747";
    plane1.speed = 900;

    plane1.fly();

    return 0;
}