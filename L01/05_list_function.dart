void main(){
  final score = [82, 91, 75, 68];
  final price = [130, 45, 300];
  final nums = [3, 8, 12, 5, 7];

  final maxV = nums.reduce((a, b) => a > b ? a : b);
  print(maxV);

  final total = nums.reduce((a, b) => a + b);
  print(total);

  final sales = price.map((p) => p * 0.90).toList();
  print(sales);

  final passed = score.where((s) => s >= 80).toList();
  print(passed);

  //total score  find sum of score
  final totalScore = score.reduce((a, b) => a + b);
  print(totalScore);

  //find average score
  print((totalScore / score.length).toStringAsFixed(2));
}