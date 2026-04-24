#include <iostream>
using namespace std;

class Shape {
public:
    virtual double area() = 0; // ham thuan ao
    virtual void display() = 0;
};

class Circle : public Shape {
private:
    double radius;

public:
    Circle(double r) {
        radius = r;
    }

    double area() override {
        return 3.14 * radius * radius;
    }

    void display() override {
        cout << "Hinh tron, dien tich = " << area() << endl;
    }
};

int main() {
    Shape* s = new Circle(5);
    s->display();

    delete s;
    return 0;
}