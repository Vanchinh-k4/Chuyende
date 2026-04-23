#include <iostream>
using namespace std;

// Lop cha
class Airplane {
protected:
    string name;

public:
    Airplane(string n) {
        name = n;
    }

    // Da hinh
    virtual void fly() {
        cout << name << " dang bay\n";
    }
};

// Lop con ke thua
class FighterJet : public Airplane {
private:
    int missiles; // Dong goi

public:
    FighterJet(string n, int m) : Airplane(n) {
        missiles = m;
    }

    // Da hinh
    void fly() override {
        cout << name << " bay toc do cao\n";
    }

    // Truu tuong
    void attack() {
        cout << name << " tan cong voi "
             << missiles << " ten lua\n";
    }
};

int main() {
    FighterJet jet("F-22 Raptor", 6);

    jet.fly();
    jet.attack();

    return 0;
}