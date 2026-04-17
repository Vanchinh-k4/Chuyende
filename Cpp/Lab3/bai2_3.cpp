#include <iostream>
using namespace std;

class DongVat {
    public:
        void an() {
            cout << "Dong vat dang an \n";
        };
};
class Cho : public DongVat {
    public:
    void sua() {
        cout << "Gau Gau \n";
    }
};

int main() {
    Cho c;
    c.an();
    c.sua();
    return 0;
}