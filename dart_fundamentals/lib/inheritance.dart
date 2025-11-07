class Faculty{
  final String fname;
  final String lname;
  final String department;

  Faculty({required this.fname, required this.lname, required this.department});

  String displayName(){
    return "Full Name: $fname $lname";
  }

  double calculateAnnualSalary(){
    return 0;
  }
}

class PartTimeFaculty extends Faculty{
  final double hourlyRate;
  final int noOfHours;

  PartTimeFaculty({
    required super.fname, 
    required super.lname,
    required super.department, 
    required this.hourlyRate, 
    required this.noOfHours});

  @override
  double calculateAnnualSalary(){
    return 12 * hourlyRate * noOfHours;
  }
}

class FullTimeFaculty extends Faculty{
  final double salary;

  FullTimeFaculty({
    required super.fname, 
    required super.lname,
    required super.department, 
    required this.salary, 
  });

  @override
  double calculateAnnualSalary(){
    return 12 * salary;
  }
}

void main(){
  PartTimeFaculty p1 = PartTimeFaculty(fname: "Vinayak", lname: "Shrestha", department: "department", hourlyRate: 100, noOfHours: 100);
  print(p1.displayName());
  print(p1.calculateAnnualSalary());

  FullTimeFaculty f1 = FullTimeFaculty(fname: "Sagar", lname: "Lama", department: "department", salary: 100);
  print(f1.displayName());
  print(f1.calculateAnnualSalary());
}

 