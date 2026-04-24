#include <iostream>
#include <string>
using namespace std;

class Car { // Đây là Class (Bản thiết kế)
public:
    string brand;
    void drive() { cout << brand << " dang chay!" << endl; }
};

int main() {
    Car myCar;          // Đây là Object (Thực thể cụ thể)
    myCar.brand = "Toyota";
    myCar.drive();
    return 0;
}