Book.destroy_all
Customer.destroy_all
Order.destroy_all

gatsby = Book.create!(
  title: "The Great Gatsby",
  author: "F. Scott Fitzgerald",
  price: 14.99,
  cost_price: 6.50,
  stock: 25
)

mockingbird = Book.create!(
  title: "To Kill a Mockingbird",
  author: "Harper Lee",
  price: 12.99,
  cost_price: 5.00,
  stock: 3
)

book_1984 = Book.create!(
  title: "1984",
  author: "George Orwell",
  price: 15.99,
  cost_price: 7.20,
  stock: 18
)

hobbit = Book.create!(
  title: "The Hobbit",
  author: "J.R.R. Tolkien",
  price: 19.99,
  cost_price: 9.00,
  stock: 2
)

subtle_art = Book.create!(
  title: "The Subtle Art of Not Giving a F*ck",
  author: "Mark Manson",
  price: 24.99,
  cost_price: 11.50,
  stock: 30
)

atomic_habits = Book.create!(
  title: "Atomic Habits",
  author: "James Clear",
  price: 27.00,
  cost_price: 12.00,
  stock: 45
)

sapiens = Book.create!(
  title: "Sapiens: A Brief History of Humankind",
  author: "Yuval Noah Harari",
  price: 22.99,
  cost_price: 10.00,
  stock: 15
)

dune = Book.create!(
  title: "Dune",
  author: "Frank Herbert",
  price: 18.50,
  cost_price: 8.00,
  stock: 1
)

alice = Customer.create!(name: "Alice Johnson", email: "alice.j@example.com")
bob = Customer.create!(name: "Bob Smith", email: "bob.smith@example.com")
charlie = Customer.create!(name: "Charlie Brown", email: "charlie.b@example.com")
diana = Customer.create!(name: "Diana Prince", email: "diana.p@example.com")

SalesService.create_order(
  customer_id: alice.id,
  items: [
    { book_id: gatsby.id, quantity: 2 },
    { book_id: book_1984.id, quantity: 1 }
  ]
)

SalesService.create_order(
  customer_id: bob.id,
  items: [
    { book_id: atomic_habits.id, quantity: 3 },
    { book_id: sapiens.id, quantity: 1 }
  ]
)

SalesService.create_order(
  customer_id: charlie.id,
  items: [
    { book_id: subtle_art.id, quantity: 1 },
    { book_id: hobbit.id, quantity: 2 }
  ]
)

SalesService.create_order(
  customer_id: diana.id,
  items: [
    { book_id: gatsby.id, quantity: 1 },
    { book_id: atomic_habits.id, quantity: 1 }
  ]
)
