#include <iostream>
#include <string>
using namespace std;

// CLASS
class Car {
public:
    string brand;
    int year;

    void show() {
        cout << "Hang xe: " << brand << ", Nam: " << year << endl;
    }
};

int main() {
    // OBJECT
    Car car1;
    Car car2;

    car1.brand = "Toyota";
    car1.year = 2020;

    car2.brand = "Honda";
    car2.year = 2022;

    car1.show();
    car2.show();

    return 0;
}
