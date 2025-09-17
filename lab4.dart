//CLASSES
//1.2 making a simple book class
class Book{
    String title;
    String author;
    int numberOfPages;

    Book(this.title, this.author, this.numberOfPages);
}

//1.3 student class with grades and avg
class Student{
    String name;
    int age;
    List<double> grades;

    Student(this.name, this.age, this.grades);
    double calculateAverageGrade(List<double> grades){
        if (grades.isEmpty) return 0.0;
        double sum = 0;
        for (int number in grades){
            sum+=number;
        }
       return sum/grades.length;
    }
}

//1.4 bank account example
class BankAccount{
    String accountNumber;
    String accountHolderName;
    double balance;

    BankAccount(title.accountNumber, this.accountHolderName, this.balance);

    void deposit(double amount){
        if (amount >0){
            balance += amount;
            print("Deposited \$${amount.toString}. New balance: \$${balance.toString}");
        }else{
            print("Invalid deposit amount");
        }
    }
    void withdraw(double amount){
        if(amount>0){
            if (balance >=0){
                balance -=amount;
                print("Withdrew \$${amount.toString}. New balance: \$${balance.toString}");
            }else{
                print("Error: Cannnot withdraw the amount entered.")
            }
        }else{
            print("Invalid withdrawal amount");
        }
    }
}

//1.5 rectangle class with area/perimeter
class Rectangle{
    double width;
    double height;

    Rectangle(this.width, this.height);
    
    double get area => width*height;
    double get perimter => (width + height)*2;
}

//ENUMS
//2.2 order status enum
enum OrderStatus{pending,processing,shipped,delivered,cancelled }

//2.3 traffic light enum + function
enum TrafficLight{red, yellow, green}
String getTrafficLightAction(TrafficLight light) {
  switch (light) {
    case TrafficLight.red:
      return "Stop";
    case TrafficLight.yellow:
      return "Caution";
    case TrafficLight.green:
      return "Go";
  }
}

//2.4 user roles enum
enum UserRole{admin,editor,guest}
class User(){
    String name;
    UserRole role;

    bool hasEditPermission(){
        retutn role == UserRole.admin || role == UserRole.editor;
    }
}

//2.5 enum with values (durations)
enum TrafficLightDuration(red,yellow,green)
int get durationInSeconds {
    switch (this) {
      case TrafficLight.red:
        return 30;
      case TrafficLight.yellow:
        return 5;
      case TrafficLight.green:
        return 45;
    }
  }

//INHERITANCE
//3.2 animal sounds example
class Animal(){
    void makeSound(){
        print("Animal Sound");
    }
}
class Dog extends Animal(){
    @override
    void makeSound(){
        print("Woof");
    }
}
class Cat extends Animal(){
    @override
    void makeSound(){
        print("Meow");
    }
}

//3.3 shapes and colors
class Shape(){
    String color;
    Shape(this.color);
}
class Circle extends Shape(){
    double radius;
    Circle(this.radius, String color):super(color);
}
class Square extends Shape(){
    double sideLength;
    Square(this.sideLength, String color):super(color);
}

//3.4 employee / manager example
class Employee(){
    String name;
    double baseSalary;
    Employee(this.name, this.baseSalary);
    
}
class Manager extends Employee(){
    double bonus;
    @override
}
//3.4 same but with salary function
class Employee(){
    String name;
    double baseSalary;
    Employee(this.name, this.baseSalary);
    
}
class Manager extends Employee(){
    double bonus;
    Manager(String name, double baseSalary, this.bonus): super(name,baseSalary);

    @override
    double calculateSalary(){
        return baseSalary+bonus;
    }
}

//3.5 library items example
class LibraryItem(){
    String title;
    String id;
    LibraryItem(this.title, this.id);
    String getDetails() {
        return 'Title: $title, ID: $id';
    }
}
class Book extends LibraryItem(){
    String author;
    Book(this.author, String title, String id): super(title, id);
    @override
    String getDetails(){
        return "Book Title: $title, ID: $id, Author: $author";
    }
}
class DVD extends LibraryItem(){
    String director;
    DVD(this.director, String title, String id): super(title, id);
    @override
    String getDetails(){
        return "DVD Title: $title, ID: $id, Author: $author";
    }
}

//MIXINS
//4.2 flyer mixin (bird, plane)
mixin Flyer(){
    void swim(){
        print("Taking off!");
    }
}
class Bird with Flyer(){
    String species;
    Bird(this.species);
}
class Plane with Flyer(){
    String model;
    Plane(this.model);
}

//4.3 logger mixin example
mixin Logger(){
    void log(String message){
        print("[LOG] $message");
    }
}
class DataService with Logger(){
    void fetchData() {
    log("Fetching data");
    print("Data fetched successfully");
  }
}

//4.4 validator mixin (email, pass)
mixin Validator(){
    bool isEmailValid(String email){
        return email.contains('@') && email.contains('.');
    }
    bool isPasswordStrong(String password){
        if(password.length()>=8){
            return true;
        }
        else return false
    }
}
class UserSignUp with Validator(){
    void validateUser(String email, String password){
        print("Email valid: ${isEmailValid(email)}");
        print("Password strong: ${isPasswordStrong(password)}");
    }
}

//4.5 mixing mixins together
mixin Performer {
  void perform() {
    print("Performi
