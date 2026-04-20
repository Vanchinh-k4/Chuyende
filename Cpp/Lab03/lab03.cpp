#include<iostream>
using namespace std;
// class
class Car{
// private: Chỉ truy cập được từ bên trong chính lớp Car.    
private:
    // attributes
    int currentSpeed = 0;
    string secretGPSCode = "GPS-12345";
//Truy cập được từ bên trong lớp Car và lớp con     
protected:
    string chassisNumber = "VIN-0000";
//public: Truy cập được từ bên trong, lớp dẫn xuất và bên ngoài lớp (Hàm main)
public:
    // attributes
    string brand;
    string color;
   
    // Tính đóng gói cung cấp các hàm public để duyệt dữ liệu trước khi lưu
    void setSpeed(int speed){
        if(speed >= 0 && speed <= 300){
            currentSpeed = speed;
        } else {
            cout << "Toc do " << speed << " khong hop le" << endl;
            currentSpeed = 0;
        }
    }

    // Hàm này chứng minh truy cập từ bên trong lớp -> Cả 3 đều được
    void testAccessInsideClass() {
        cout << "Bên trong Car Public brand: " << brand << endl;
        cout << "Bên trong Car Protected chassis: " << chassisNumber << endl;
        cout << "Bên trong Car Private GPS: " << secretGPSCode << endl; // Hoàn toàn hợp lệ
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
// Lớp GasCar kế thừa public: từ Car nó tự động có sẵn brand, color, currentSpeed... 
// mà bạn không cần phải gõ code khai báo lại
class GasCar : public Car {
public:
    int fuelCapacity;

    // Hàm này chứng minh truy cập từ lớp dẫn xuất 
    void testAccessFromDerivedClass() {
        cout << "\nTest truy cap tu lop GasCar" << endl;
        
        // public
        brand = "Toyota"; 
        cout << "1. Public brand -> Thanh cong" << endl;

        // protected
        chassisNumber = "VIN-TOYOTA-999"; 
        cout << "2. Protected chassisNumber -> Thanh cong, So khung: " << chassisNumber << endl;

        // private 
        cout << "3. Private secretGPSCode -> That bai" << endl;
    }
    
     void doXang() {
        cout << "Xang da bom day " << fuelCapacity << " lit vao xe." << endl;
    }   

    void startEngine() override {
        cout << "Dong co xang khoi dong di khoang 2 tuan se dot "<<fuelCapacity<<" lit" << endl;
    }
};

// Tính kế thừa giúp lớp ElectricCar cũng thừa hưởng mọi thứ từ Car y như GasCar.
class ElectricCar : public Car {
public:    int batteryLevel;     

    void sacPin() {
        cout << "Sac da day " << batteryLevel << " % vao xe." << endl;
    }   
    // Tính đa hình
    // Cùng là hàm startEngine, nhưng xe điện lại có thân hàm chạy kiểu khác xe xăng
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
     //  Tính đóng gói
    myGasCar.setSpeed(120);  
    myGasCar.displayDashboard();
    myGasCar.doXang();
    myGasCar.startEngine();
   

    ElectricCar myElectricCar;
    myElectricCar.brand = "VinFast";
    myElectricCar.color = "Red";
    myElectricCar.batteryLevel = 100;
    // Tính đóng gói
    myElectricCar.setSpeed(100);
    myElectricCar.displayDashboard();
    myElectricCar.sacPin();
    myElectricCar.startEngine();


    //Tính đa hình
    cout << "Test tinh da hinh." << endl;
    // Dùng mảng con trỏ của lớp cha để quản lý chung các đối tượng của lớp con.
    Car* listCar[2];
    listCar[0] = &myGasCar;
    listCar[1] = &myElectricCar;
    for(int i = 0; i < 2; i++){
        listCar[i]->displayDashboard();
        listCar[i]->startEngine();  
    }

    cout << "\nTest truy cap tu ben trong lop Car" << endl;
    myGasCar.testAccessInsideClass();

    cout << "\nTest truy cap tu ben ngoai lop - Ham Main" << endl;
    
    // public
    myGasCar.brand = "Toyota";
    myGasCar.color = "Black";
    cout << "1. Public brand, color -> Thanh cong" << endl;

    // protected
    cout << "2. Protected chassisNumber -> that bai" << endl;

    // private 
    cout << "3. Private secretGPSCode -> That bai" << endl;


    // Gọi hàm test từ lớp con để chứng minh bảng yêu cầu
    myGasCar.testAccessFromDerivedClass();

    return 0;
}