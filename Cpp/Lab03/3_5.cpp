#include <iostream>
#include <string>
using namespace std;

class BankAccount {
private:
    string owner;
    double balance;

public:
    BankAccount(string owner, double balance) {
        this->owner = owner;
        this->balance = balance;
    }

    void deposit(double money) {
        if (money > 0) {
            balance += money;
        }
    }

    void withdraw(double money) {
        if (money > 0 && money <= balance) {
            balance -= money;
        } else {
            cout << "So tien rut khong hop le." << endl;
        }
    }

    double getBalance() {
        return balance;
    }

    string getOwner() {
        return owner;
    }
};

int main() {
    BankAccount acc("Phan Gia Hoang", 1000);

    acc.deposit(500);
    acc.withdraw(300);

    cout << "Chu tai khoan: " << acc.getOwner() << endl;
    cout << "So du hien tai: " << acc.getBalance() << endl;

    return 0;
}