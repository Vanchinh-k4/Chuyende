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

// Tính kế thừa
class GasCar : public Car {
public:
    int fuelCapacity;

     void doXang() {
        cout << "Xang da bom day " << fuelCapacity << " lit vao xe." << endl;
    }   

    void startEngine() override {
        cout << "Dong co xang khoi dong di khoang 2 tuan se dot "<<fuelCapacity<<" lit" << endl;
    }

   
};
int main()
{
    // object
    GasCar myCar;
    myCar.brand = "Toyota";
    myCar.color = "Black";
    myCar.fuelCapacity = 50;    
    myCar.displayDashboard();
    myCar.doXang();

    myCar.startEngine();
    return 0;
}