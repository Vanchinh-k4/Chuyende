#include <iostream>
using namespace std;

class baseclass{
private:
    int privatevariable;
protected:
    int protectedvariable;
public:
    int publicvariable;

    void setvalue(int a, int b, int c){
        privatevariable =a;
        protectedvariable = b;
        publicvariable = c;
    }

    void showValues() {
        cout<<"Inside Base class:\n";
        cout<<"private = "<<privatevariable<<endl;
        cout<<"protected ="<< protectedvariable<<endl;
        cout<<"public = "<<publicvariable<<endl;
    }
};

class inheritclass : public baseclass{
public:
    void frominherit(){ //ham nay chi cho goi dc 2 bien protected va public
        cout<<"Inside Base class:\n";
        cout<<"protected ="<< protectedvariable<<endl;
        cout<<"public = "<<publicvariable<<endl;
    }
};

int main(){
    baseclass b;
    b.setvalue(3,5,7);

    //cout<<b.privatevariable; ngoai ham chinh no 
    //cout<<b.protectedvariable; ngoai ham chinh no va ham ke thua 
    cout<<b.publicvariable; 
}