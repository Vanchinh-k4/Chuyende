#include <iostream>
using namespace std;

class animal {
public:
    virtual void sound() = 0; 
}; // day la lop truu tuong

class dog : public animal {
    void sound(){
        cout<<"Bark bark"<<endl; //overide ham sound
    }
};

class cat : public animal {
    void sound(){
        cout<<"Meo meo"<<endl; // overide ham sound
    }
};
int main(){ // goi ham theo kieu truu tuong 
    animal* animal1 = new dog();//constructor mac dinh 
    animal* animal2 = new cat();//constructor mac dinh 

    (*animal1).sound();
    (*animal2).sound();

}