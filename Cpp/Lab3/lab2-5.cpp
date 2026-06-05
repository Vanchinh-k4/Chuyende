#include <iostream>
using namespace std;

class Animal {
private:
    string name;
    int age;

public:
    void setName(string n) { name = n; }
    void setAge(int a) { if (a > 0) age = a; }

    string getName() { return name; }
    int getAge() { return age; }

    void showInfo() {
        cout << name << " - " << age << endl;
    }
};

int main() {
    Animal a;
    a.setName("Van Thien");
    a.setAge(3);
    a.showInfo();
}