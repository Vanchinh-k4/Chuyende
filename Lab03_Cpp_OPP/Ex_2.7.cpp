#include <iostream>
using namespace std;

// Class cha
class HangXe {
public:
    string hang = "Toyota";     // public

protected:
    string dongXe = "Camry";    // protected

private:
    int nam = 2022;             // private

public:
    void hienThi() {
        cout << "Trong HangXe: " << hang << " " << dongXe << " " << nam << endl;
    }
};

// Class con
class XeCon : public HangXe {
public:
    void truyCap() {
        cout << "Trong XeCon: " << endl;

        cout << hang << endl;
        cout << dongXe << endl;

        // cout << nam << endl;
    }
};

int main() {
    HangXe x;
    x.hienThi();

    cout << "\nNgoai class:\n";
    cout << x.hang << endl;

    cout << x.dongXe << endl;
    cout << x.nam << endl;

    cout << "\nTrong class con:\n";
    XeCon c;
    c.truyCap();

    return 0;
}
