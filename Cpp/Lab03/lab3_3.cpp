#include <iostream>
using namespace std;

class Airplane {
public:
    void fly() {
        cout << "May bay dang bay\n";
    }
};

// Lop con
class FighterJet : public Airplane {
public:
    void attack() {
        cout << "May bay chien dau tan cong!\n";
    }
};

int main() {
    FighterJet jet;

    jet.fly();      // Ke thua tu Airplane
    jet.attack();

    return 0;
}