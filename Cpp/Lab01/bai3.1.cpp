#include <iostream>
using namespace std;

class Student {
public:
    string name;
    int age;

    void input() {
        cout << "Nhap ten: ";
        cin >> name;
        cout << "Nhap tuoi: ";
        cin >> age;
    }

    void output() {
        cout << "Ten: " << name << endl;
        cout << "Tuoi: " << age << endl;
    }
};

int main() {
    Student sv1; // object

    sv1.input();
    sv1.output();

    return 0;
}







