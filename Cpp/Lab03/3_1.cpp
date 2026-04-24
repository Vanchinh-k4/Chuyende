#include <iostream>
#include <string>
using namespace std;

class Student {
private:
    string name;
    string studentId;

public:
    Student(string name, string studentId) {
        this->name = name;
        this->studentId = studentId;
    }

    void introduce() {
        cout << "Xin chao, minh la " << name
             << " - MSSV: " << studentId << endl;
    }
};

int main() {
    // Class: Student la khuon mau
    // Object: s1, s2 la doi tuong duoc tao ra tu class Student
    Student s1("Phan Gia Hoang", "Hoang22IT100");
    Student s2("Nguyen Van A", "SV002");

    s1.introduce();
    s2.introduce();

    return 0;
}