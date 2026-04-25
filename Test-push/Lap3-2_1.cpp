#include <iostream>
using namespace std;

class human  {
    string name; 
    int age;  
public:
void identifies(int tuoi,string ten){
        age  = tuoi;
        name = ten;
    }
    
}; // lop human co 2 thuoc tinh la ten va tuoi, co chuc nang la dinh danh  

void main(){
    human h; 
    h.identifies(34, "NguyenVanThien"); // doi tuong (thuoc lop human), duoc set ten la nguyenvanthien va set tuoi la 34
}