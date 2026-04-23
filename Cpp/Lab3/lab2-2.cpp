#include <iostream>
using namespace std;

class BankAccount {
private:
    double balance;

public:
    void guitien(double money) {
        balance += money;
    }

    void xemsodu() {
        cout << "So du: " << balance << endl;
    }
};

int main() {
    BankAccount acc;
    acc.guitien(500);
    acc.xemsodu();
}