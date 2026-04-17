#include <iostream>
using namespace std;

class shape {
public:
    int height;
    int width;
public:
    void set(int w = 0, int h = 0) {
        width = w;
        height = h;
    }
    virtual int surface(){
        cout<<"Here is parent class";
        return 0;
    }
};

class rectangle : public shape {
public:
    void setrectangle(int w = 0, int h = 0) {
        width = w;
        height = h;
    }
     int surface(){
        cout<<"Here is rectangle class";
        return (height*width);
     }
};

class triangle : public shape {
public:
    void settriangle(int w = 0, int h = 0) {
        width = w;
        height = h;
    }
     int surface(){
        cout<<"Here is triangle class";
        return ((height*width)/2);
     }
};

int main(){
    shape* shape_;
    rectangle rect;
    rect.setrectangle(3,5);

    triangle tria;
    tria.settriangle(10,10);
    
    shape_ = &rect;
    (*shape_).surface();

    shape_ = &tria;
    (*shape_).surface();

    return 0;
}