#include <iostream>
#include <string>
using namespace std;

class Computer {
public:
    string brand;
    
    void hello() {
        cout << "Day la may tinh nhan hieu: " << brand << endl;
    }
};

int main() {
    Computer c1; // Object 1
    c1.brand = "Dell";
    c1.hello();

    Computer c2; // Object 2
    c2.brand = "HP";
    c2.hello();
    return 0;
}