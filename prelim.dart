import 'dart:io';

double computeAverage(List<double> scores) {
  double sum = 0;
  for (double score in scores) {
    sum += score;
  }
  return sum / scores.length;
}

void main() {
  
  stdout.write("Enter student name: ");
  String? name = stdin.readLineSync();
  if (name == null || name.trim().isEmpty) {
    print("Invalid name input.");
    return;
  }

  stdout.write("Enter age: ");
  int? age = int.tryParse(stdin.readLineSync() ?? '');
  if (age == null || age <= 0) {
    print("Enter your age.");
    return;
  }

  // Declared the scores list before using the loop

  List<double> scores = [];

  for (int i = 1; i <= 3; i++) {
    stdout.write("Enter quiz $i: ");
    double? score = double.tryParse(stdin.readLineSync() ?? " ");

    if (score == null) {
      print("enter a  value.");
      return;
    }
    scores.add(score);
  }

  double average = computeAverage(scores);
  String status;
  String remark;

  if (average >= 75) {
    status = "Passed";
    if (average >= 90) {
      remark = "Excellent work.";
    } else if (average >= 80) {
      remark = "Good job, keep it up!";
    } else {
      remark = "Fair effort.";
    }
  } else {
    status = 'Failed';
    remark = 'Needs improvement, please seek extra help.';
  }

  // Updated to toStringAsFixed(2) to preserve decimal accuracy for grade averages
  print('\nAverage: ${average.toStringAsFixed(2)}');
  print('Status: $status');
  print('Remark: $remark');
}

