#include <iostream>
#include <vector>
using namespace std;

// ====================== 1. ABSTRACTION (Trừu tượng) ======================
class Animal {                   
public:
    virtual void makeSound() = 0;   
    virtual void move() = 0;
    virtual ~Animal() {}         
};

// ====================== 2. INHERITANCE (Kế thừa) ======================
class Dog : public Animal {
private:                      
    string name;
    int age;

public:
    Dog(string n, int a) : name(n), age(a) {}

    string getName() const { return name; }
    void setAge(int a) { if (a > 0) age = a; }

    void makeSound() override {
        cout << name << " (Dog): Gâu Gâu!!!" << endl;
    }

    void move() override {
        cout << name << " đang chạy bằng 4 chân." << endl;
    }
};

class Cat : public Animal {
private:
    string name;
    string color;

public:
    Cat(string n, string c) : name(n), color(c) {}

    void makeSound() override {
        cout << name << " (Cat): Meo Meo!!!" << endl;
    }

    void move() override {
        cout << name << " đang nhảy nhẹ nhàng." << endl;
    }
};

// ====================== 3. POLYMORPHISM (Đa hình) ======================
class Zoo {
private:
    vector<Animal*> animals;   

public:
    void addAnimal(Animal* animal) {
        animals.push_back(animal);
    }

    void showAllSounds() {
        cout << "\n=== Tiếng kêu trong Sở Thú ===\n";
        for (Animal* a : animals) {
            a->makeSound();       
        }
    }

    void showAllMovements() {
        cout << "\n=== Cách di chuyển ===\n";
        for (Animal* a : animals) {
            a->move();
        }
    }

    ~Zoo() {
        for (Animal* a : animals) {
            delete a;   
        }
    }
};

// ====================== MAIN ======================
int main() {
    cout << "=== CHUONG TRINH THE HIEN 4 TINH CHAT OOP ===\n\n";

    Zoo zoo;

    Animal* dog1 = new Dog("Milu", 3);
    Animal* dog2 = new Dog("Rex", 5);
    Animal* cat1 = new Cat("Tom", "Trang");
    Animal* cat2 = new Cat("Luna", "Den");

    zoo.addAnimal(dog1);
    zoo.addAnimal(dog2);
    zoo.addAnimal(cat1);
    zoo.addAnimal(cat2);

    zoo.showAllSounds();
    zoo.showAllMovements();

    Dog* myDog = new Dog("Buddy", 2);
    cout << "\nTen cho: " << myDog->getName() << endl;
    myDog->setAge(4);
    delete myDog;

    return 0;
}