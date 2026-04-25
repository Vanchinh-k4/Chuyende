#include <iostream>
using namespace std;

class shape {
protected:             
    int width;
    int height;

public:
    void set(int w, int h) {   
        width = w;
        height = h;
    }

    virtual int area() = 0;
};

class rectangle : public shape {
public:
    int area() {
        return width * height;
    }
};

class triangle : public shape {
public:
    int area() {
        return (width * height) / 2;
    }
};

int main() {
    shape* s;  

    rectangle rect;
    rect.set(4, 5);

    triangle tri;
    tri.set(10, 6);

    s = &rect;
    cout << "Rectangle area: " << s->area() << endl;

    s = &tri;
    cout << "Triangle area: " << s->area() << endl;

    return 0;
}