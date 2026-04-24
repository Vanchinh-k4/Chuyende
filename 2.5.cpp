#include <iostream>
using namespace std;

class Employee {
private:
    int salary; // Không cho phép truy cập trực tiếp từ bên ngoài
public:
    void setSalary(int s) {
        if (s > 0) salary = s; // Kiểm soát dữ liệu đầu vào
        else cout << "Luong khong hop le!" << endl;
    }
    int getSalary() { return salary; }
};

int main() {
    Employee e;
    e.setSalary(5000);
    cout << "Luong nhan vien: " << e.getSalary() << endl;
    return 0;
}