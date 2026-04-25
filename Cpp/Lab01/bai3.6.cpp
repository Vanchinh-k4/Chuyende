#include <iostream>
using namespace std;

// Tính trừu tượng + đóng gói
class Person {
protected:
    string name;
    int age;

public:
    void setInfo(string n, int a) {
        name = n;
        age = a;
    }

    void showInfo() {
        cout << "Ten: " << name << endl;
        cout << "Tuoi: " << age << endl;
    }

    virtual void work() {
        cout << "Person dang lam viec..." << endl;
    }
};

// Tính kế thừa
class Student : public Person {
public:
    // Tính đa hình
    void work() override {
        cout << "Sinh vien dang hoc..." << endl;
    }
};

int main() {
    Student s;

    s.setInfo("Duc", 22);

    cout << "Thong tin sinh vien:" << endl;
    s.showInfo();

    s.work();

    return 0;
}