// Count Word Frequency

import 'dart:math';

Map<String,int> countWordFrequency(List<String> words){
  Map<String,int> wordFrequency = {};
  for(String word in words){
     if(wordFrequency.containsKey(word)){
       wordFrequency[word] = wordFrequency[word]! + 1;
     }else{
       wordFrequency[word] = 1 ;
     }
  }
  return wordFrequency;
}


void main(){
  print(countWordFrequency(["cat", "dog", "cat", "bird", "dog", "dog", "fish", "cat"]));
  print(countWordFrequency(["apple", "banana", "apple", "orange", "banana", "apple"]));
  print(countWordFrequency(["Ahmed", "Mona", "Ali", "Ahmed", "Sara", "Mona", "Ahmed", "Omar", "Ali", "Sara", "Sara"]));

}