/*String tag({required String name,
String grade = 'B'}) {
return "Name: $name, Grade: $grade";
}
*/


String tag({
  required String name,
  String grade = 'B'
}) => '$name ($grade)';

double area(double w, double h) => w * h;
bool isPass(int score) => score >= 50;

void main() {
  print(isPass(72));
  print(area(3, 4));
  print(tag(name: 'Thew'));
  print(tag(name: 'chokun', grade: 'A'));
  print(tag(grade: 'S', name: 'Joke'));
  //print(tag(grade: 'C')); can't course have np name (It's required)
}