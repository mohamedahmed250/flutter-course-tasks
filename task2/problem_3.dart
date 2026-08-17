//Count Even Numbers

int countEvenNumbers(List<int> numbers){
  int numberOfEven = 0;
  for(int number in numbers){
    if(number %2 == 0){
      numberOfEven++;
    }
  }
  return numberOfEven;
}

void main(){
  print(countEvenNumbers([2,4,6,8,10,12]));
  print(countEvenNumbers([1,3,5,7,9,11,13]));
  print(countEvenNumbers([1,3,24,2,16,20]));

}