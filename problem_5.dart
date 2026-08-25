class Book{
String author;
String title;
bool isBorrowed;

Book(this.author, this.title, this.isBorrowed);
}

class Library {
List<Book> books;

Library(this.books);

void add(Book book) {
  books.add(book);
}

void borrow(String title) {
  for (Book book in books) {
    if(book.title == title){
      if(book.isBorrowed){
        print("Sorry, the book is already borrowed");
      }else{
        print("The book is available to borrow");
        book.isBorrowed = true;
      }
      return;
    }
  }
  print("Sorry, book not found");
}
void returnBook(String title){
  for(Book book in books){
    if(book.title == title){
      book.isBorrowed = false;
      print("Book returned successfully");
      return;
    }
  }
  print("Book not found");
}

void displayBooks(){
  for(Book book in books){
    print(book.title);
    print(book.author);
    print(book.isBorrowed);
  }
}
}

void main(){
  Book book1 = Book("Ahmed Khaled", "Clean Code", false);
  Book book2 = Book("Robert Martin", "Design Patterns", false);
  Book book3 = Book("George Orwell", "1984", true);

  Library library = Library([book1, book2, book3]);
  library.displayBooks();

  Book book4 = Book("Rowling", "Harry Potter", false);
  library.add(book4);

  library.borrow("Clean Code");
  library.borrow("Clean Code");
  library.borrow("1984");
  library.borrow("The Hobbit");
  library.returnBook("Clean Code");
  library.returnBook("The Hobbit");
}
