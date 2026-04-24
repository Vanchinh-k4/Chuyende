#include <iostream>
using namespace std;

// 1. Trừu tượng (Abstraction)
class Shape {
public:
    virtual void draw() = 0; // Pure virtual function
};

// 2. Kế thừa (Inheritance)
class Circle : public Shape {
private:
    float radius; // 3. Đóng gói (Encapsulation)
public:
    Circle(float r) : radius(r) {}
    
    // 4. Đa hình (Polymorphism)
    void draw() override {
        cout << "Ve hinh tron ban kinh: " << radius << endl;
    }
};

int main() {
    Shape* s = new Circle(5.5);
    s->draw();
    delete s;
    return 0;
}