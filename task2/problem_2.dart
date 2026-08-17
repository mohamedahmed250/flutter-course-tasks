// Find Maximum
int max = 0;
int findMaximum (List<int> numbers){
  for(int number in numbers) {
    if (max >= number) {
      max = max;
    } else {
      max = number;
    }
  }
  return max;
}

void main() {
  print(findMaximum([10,20,5,8,90,57]));
  print(findMaximum([5,4,8,10,20,54,789,6,8]));

}