class Book{
  String title;
  String author;
  int price;

  Book(this.title, this.author, this.price);

  void displayBookInfo(){
    print("${this.title}  ${this.author}  ${this.price}");
  }
}

void main(){
  Book book_1 = Book("The true promise", "Taha Hussein", 250);
  Book book_2 = Book("Black soldier", "Youssef Idris", 200);
  Book book_3 = Book("Tayba struggle", "Naguib Mahfouz", 300);

  book_1.displayBookInfo();
  book_2.displayBookInfo();
  book_3.displayBookInfo();

}