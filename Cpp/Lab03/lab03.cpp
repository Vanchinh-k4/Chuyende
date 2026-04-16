#include<iostream>
using namespace std;
// class
class Car{
public:
    // attributes
    string brand;
    string color;

    // Tính trừu tượng
    virtual void startEngine() = 0; // pure virtual function
    // method
    void displayDashboard(){
        cout<<"Hang xe: "<<brand<<endl;
        cout<<"Mau sac: "<<color<<endl;
    }
};  

class GasCar : public Car {
public:
    void startEngine() override {
        cout << "Dong co xang da khoi dong." << endl;
    }
};
int main()
{
    // object
    GasCar myCar;
    myCar.brand = "Toyota";
    myCar.color = "Black";    
    myCar.displayDashboard();
    myCar.startEngine();
    return 0;
}