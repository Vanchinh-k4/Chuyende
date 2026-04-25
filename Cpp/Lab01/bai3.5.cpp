#include <iostream>
using namespace std;

class Person {
private:
    int age; // thuộc tính private, không truy cập trực tiếp bên ngoài

public:
    void setAge(int a) {
        age = a;
    }

    int getAge() {
        return age;
    }
};

int main() {
    Person p;

    p.setAge(20);

    cout << "Tuoi: " << p.getAge() << endl;

    return 0;
}