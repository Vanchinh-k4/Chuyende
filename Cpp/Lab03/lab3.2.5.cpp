#include <iostream>
using namespace std;

class Account {
private:
    string pin = "1234";
public:
    void checkPin(string input) {
        if (input == pin) cout << "Dang nhap thanh cong!" << endl;
        else cout << "Sai ma PIN!" << endl;
    }
};

int main() {
    Account myAcc;
    myAcc.checkPin("1111");
    myAcc.checkPin("1234");
    return 0;
}