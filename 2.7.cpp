#include <iostream>
#include <string>

using namespace std;

class Base {
public:
    int publicVar = 1;     // Bất kỳ ai cũng có thể truy cập
protected:
    int protectedVar = 2;  // Chỉ lớp này và lớp con (lớp dẫn xuất) truy cập được
private:
    int privateVar = 3;    // CHỈ nội bộ lớp này mới truy cập được
};

// Lớp dẫn xuất (Lớp con) kế thừa từ Base
class Derived : public Base {
public:
    void accessMembers() {
        cout << "Truy cap tu lop con:" << endl;
        cout << "- Public: " << publicVar << " (Thành công)" << endl;
        cout << "- Protected: " << protectedVar << " (Thành công)" << endl;
        
        // cout << "- Private: " << privateVar; 
        // DÒNG TRÊN SẼ BÁO LỖI: Lớp con không có quyền xem đồ riêng của lớp cha.
    }
};

int main() {
    Base obj;
    Derived childObj;

    cout << "--- Truy cap tu ben ngoai (main) ---" << endl;
    cout << "Public: " << obj.publicVar << " (OK)" << endl;

    // cout << obj.protectedVar; 
    // LỖI: 'main' là người lạ, không được xem Protected.

    // cout << obj.privateVar;   
    // LỖI: 'main' càng không thể xem Private.

    cout << "\n--- Truy cap thong qua lop con ---" << endl;
    childObj.accessMembers();

    return 0;
}