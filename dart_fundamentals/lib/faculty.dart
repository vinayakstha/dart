// fname lname department salary

class Faculty{
  final String _fname;
  final String _lname;
  final String _department;
  final double _salary;

  Faculty(this._fname, this._lname, this._department, this._salary);

  String fullName(){
    return '$_fname $_lname';
  }

  double calculateSalary(){
    return _salary;
  }

}

void main(){
  Faculty f = Faculty('Vinayak', 'Shrestha', 'Computer', 100);
  print(f.fullName());
  print(f.calculateSalary());
}
