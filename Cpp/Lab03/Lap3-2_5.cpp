#include <iostream>
using namespace std;

class character {
private:
    string name; 
    int mana; 
    int health;
public: 
    void setinfor(string name1, int mana1, int health1){
        name = name1;
        mana = mana1;
        health = health1;
    }
    void checkinfor(){
        cout<<"Chracter name"<<name<<endl; 
        cout<<"Character mana"<<mana<<endl;
        cout<<"Character health"<<health<<endl;
    }
};

class game {
public:
    void check(character &c){
        c. checkinfor();
    }
};

int main(){
    character c1; 
    c1.setinfor("Thien", 100, 100);

    game g;
    g.check(c1);


}
