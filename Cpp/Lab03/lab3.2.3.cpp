#include <iostream>
using namespace std;

class Vehicle {
public:
    string brand;

    void honk() {
        cout << "Beep beep" << endl;
    }
};

class Car : public Vehicle {
public:
    void display() {
        cout << "Car brand: " << brand << endl;
    }
};

class Bike : public Vehicle {
public:
    void display() {
        cout << "Bike brand: " << brand << endl;
    }
};

int main() {
    Car car;
    Bike bike;

    car.brand = "Toyota";
    bike.brand = "Honda";

    car.honk();
    car.display();

    bike.honk();
    bike.display();

    return 0;
}