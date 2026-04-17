#include<iostream>
using namespace std;
// class
class Car{
private:
    // attributes
    int currentSpeed = 0;
public:
    // attributes
    string brand;
    string color;

    void setSpeed(int speed){
        if(speed >= 0 && speed <= 300){
            currentSpeed = speed;
        } else {
            cout << "Toc do " << speed << " khong hop le" << endl;
            currentSpeed = 0;
        }
    }
    int getSpeed() {
        return currentSpeed;
    }
    // Tính trừu tượng
    virtual void startEngine() = 0; // pure virtual function
    // method
    void displayDashboard(){
        cout<<"Hang xe: "<<brand<<endl;
        cout<<"Mau sac: "<<color<<endl;
        cout<<"Toc do hien tai: "<<currentSpeed<<" km/h"<<endl;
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
class ElectricCar : public Car {
public:    int batteryLevel;     

    void sacPin() {
        cout << "Sac da day " << batteryLevel << " % vao xe." << endl;
    }   

    void startEngine() override {
        cout << "Dong co dien khoi dong di khoang 1 tuan se dot "<<batteryLevel<<" %" << endl;
    }
};
int main()
{
    // object
    GasCar myGasCar;
    myGasCar.brand = "Toyota";
    myGasCar.color = "Black";
    myGasCar.fuelCapacity = 50;    
    myGasCar.displayDashboard();
    myGasCar.doXang();
    myGasCar.startEngine();
    //  Tính đóng gói
    myGasCar.setSpeed(120);

    ElectricCar myElectricCar;
    myElectricCar.brand = "VinFast";
    myElectricCar.color = "Red";
    myElectricCar.batteryLevel = 100;
    myElectricCar.displayDashboard();
    myElectricCar.sacPin();
    myElectricCar.startEngine();
    // Tính đóng gói
    myElectricCar.setSpeed(100);


    //Tính đa hình
    cout << "Test tinh da hinh." << endl;
    Car* listCar[2];
    listCar[0] = &myGasCar;
    listCar[1] = &myElectricCar;
    for(int i = 0; i < 2; i++){
        listCar[i]->displayDashboard();
        listCar[i]->startEngine();  
    }
    return 0;
}