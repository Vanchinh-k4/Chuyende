#include<iostream>
using namespace std;


class Student
{
private:
    string id;
    string  name;
public:
    Student(string id, string name)
    {
        this->id = id;
        this->name = name;
    }
    void display()
    {        cout << "ID: " << id << endl;
        cout << "Name: " << name << endl;
    }
};
int main()
{
    Student s("001", "Thanh Lan");
    s.display();
    return 0;
}