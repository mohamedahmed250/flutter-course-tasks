// Calculate Sum
int sum = 0 ;
int calculateSum(List<int> numbers){
  for(int number in numbers){
    sum+=number;
  }
  return sum;
}
void main(){

  print(calculateSum([1,2,3,4,5,6,7,8,9,10]));

}