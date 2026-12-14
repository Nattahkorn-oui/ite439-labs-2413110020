/*String greet(String name, int age) {
  return "Hi $name,Age $age";
}*/

String greet({
  required String name,
  int age = 18,
}) => "Hi $name, Age $age";

void main() {
  /*print(greet('Thew', 21));
  print(greet('Joke', 21));*/
  print(greet(name: 'Thew', age: 21));
  print(greet(age: 21 ,name: 'Joke'));
}