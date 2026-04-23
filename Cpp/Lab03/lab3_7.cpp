#include <iostream>
using namespace std;

class Airplane {
private:
    int engineCode; // chi truy cap trong class

protected:
    int fuel; // lop con truy cap duoc

public:
    string name; // truy cap moi noi

    Airplane() {
        engineCode = 12345;
        fuel = 1000;
        name = "Airbus A320";
    }

    void showInfo() {
        cout << "Engine Code: " << engineCode << endl;
        cout << "Fuel: " << fuel << endl;
        cout << "Name: " << name << endl;
    }
};

class CargoPlane : public Airplane {
public:
    void display() {
        // cout << engineCode; // Loi vi private

        cout << "Fuel: " << fuel << endl; // protected truy cap duoc
        cout << "Name: " << name << endl; // public truy cap duoc
    }
};

int main() {
    CargoPlane cp;

    cp.name = "Boeing 777F"; // public truy cap duoc

    cp.display();

    // cp.fuel = 500; // Loi vi protected
    // cp.engineCode = 111; // Loi vi private

    return 0;
}