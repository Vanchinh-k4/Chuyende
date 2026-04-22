#include <iostream>
using namespace std;

//class
class HinhChuNhat {
public:
    double dai;
    double rong;
    double tinhDienTich() {
        return dai * rong;
    }
};

int main() {
    // Tạo object từ class
    HinhChuNhat hcn1; 
    hcn1.dai = 5;
    hcn1.rong = 3;
    
    HinhChuNhat hcn2;  
    hcn2.dai = 4;
    hcn2.rong = 2;
    
    cout << "Dien tich hcn1: " << hcn1.tinhDienTich() << endl;
    cout << "Dien tich hcn2: " << hcn2.tinhDienTich() << endl;
    
    // Class: HinhChuNhat 
    // Object: hcn1, hcn2 
    return 0;
}
