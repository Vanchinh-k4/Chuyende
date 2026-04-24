#include <iostream>
#include <string>
using namespace std;

class FatherPC {
private:   string secret = "Admin123";
protected: string chip = "Intel i7";
public:    string name = "Mainframe";
};

class ChildPC : public FatherPC {
public:
    void checkAccess() {
        cout << "Name: " << name << " (Public - OK)" << endl;
        cout << "Chip: " << chip << " (Protected - OK)" << endl;

    }
};

int main() {
    ChildPC obj;
    obj.checkAccess();
    cout << "Truy cap tu main: " << obj.name << " (Public - OK)" << endl;

    return 0;
}