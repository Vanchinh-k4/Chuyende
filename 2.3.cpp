#include <iostream>
#include <string>
using namespace std;

class Person { // Lớp Cha
public:
    string name;
    void speak() { cout << name << " dang noi chuyen." << endl; }
};

class Student : public Person { // Lớp Con kế thừa từ Person
public:
    string school;
    void study() { cout << name << " dang hoc tai " << school << endl; }
};

int main() {
    Student s;
    s.name = "Nguyen Van A"; // Dùng thuộc tính từ lớp Cha
    s.school = "Dai hoc Bach Khoa";
    s.speak(); // Dùng phương thức từ lớp Cha
    s.study();
    return 0;
}