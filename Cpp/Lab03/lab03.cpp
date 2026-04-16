#include<iostream>
using namespace std;
// class
class Car{
public:
    // attributes
    string brand;
    string color;
    // method
    void displayDashboard(){
        cout<<"Hang xe: "<<brand<<endl;
        cout<<"Mau sac: "<<color<<endl;
    }
};

int main()
{
    // object
    Car myCar;
    myCar.brand = "Toyota";
    myCar.color = "Black";    
    myCar.displayDashboard();
    return 0;
}