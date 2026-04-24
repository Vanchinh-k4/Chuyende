#include <iostream>
#include <string>
using namespace std;

class Machine {
public:
    string powerSource = "Electric";
};

class PC : public Machine {
public:
    void showInfo() {
        cout << "May tinh su dung nguon: " << powerSource << endl;
    }
};

int main() {
    PC myPC;
    myPC.showInfo();
    return 0;
}