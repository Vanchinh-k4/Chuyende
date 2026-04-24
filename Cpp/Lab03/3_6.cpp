#include <iostream>
#include <string>
using namespace std;

// Truu tuong
class Employee {
protected:
    string name;   // dong goi + protected
    int age;

public:
    Employee(string name, int age) {
        this->name = name;
        this->age = age;
    }

    virtual double calculateSalary() = 0; // da hinh + truu tuong

    void showInfo() {
        cout << "Ten: " << name << ", tuoi: " << age << endl;
    }
};

// Ke thua
class FullTimeEmployee : public Employee {
private:
    double fixedSalary;

public:
    FullTimeEmployee(string name, int age, double fixedSalary)
        : Employee(name, age) {
        this->fixedSalary = fixedSalary;
    }

    double calculateSalary() override {
        return fixedSalary;
    }
};

class PartTimeEmployee : public Employee {
private:
    int workingHours;
    double hourlyRate;

public:
    PartTimeEmployee(string name, int age, int workingHours, double hourlyRate)
        : Employee(name, age) {
        this->workingHours = workingHours;
        this->hourlyRate = hourlyRate;
    }

    double calculateSalary() override {
        return workingHours * hourlyRate;
    }
};

int main() {
    Employee* e1 = new FullTimeEmployee("Hoang", 21, 12000000);
    Employee* e2 = new PartTimeEmployee("An", 20, 80, 50000);

    e1->showInfo();
    cout << "Luong: " << e1->calculateSalary() << endl;

    e2->showInfo();
    cout << "Luong: " << e2->calculateSalary() << endl;

    delete e1;
    delete e2;
    return 0;
}