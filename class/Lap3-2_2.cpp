#include <iostream>
#include <string>
using namespace std;


class human {
public:
    string name; 
    int age; 


}; //lop human co 2 thuoc tinh la ten va tuoi 

class student : public human {
    double mark; 
    string grade;
public:
    void givemark(string ten,int tuoi, string khoi, double diem){
        name = ten; 
        age = tuoi; 
        grade = khoi;
        mark = diem;
    }
    void showinfor(){
        cout<<"Ten sinh vien"<<name;
        cout<<"Tuoi sinh vien"<<age;
        cout<<"Nam hoc cua sinh vien"<<grade;
        cout<<"Diem cua sinh vien"<<mark;
    }
}; // lop student ke thua tu lop cha la human va co them 2 thuoc tinh la diem va khoi, co function cham diem va show thong tin 
int main(){
    student student_1;
    student_1.givemark("Thien",34, "sinh vien dai hoc", 8.5);
    student_1.showinfor();
}
