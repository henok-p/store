# Bookstore Hub

Bookstore Hub is a Ruby on Rails 8 application designed for bookstore owners to manage inventory, track customers, process point-of-sale (POS) orders, and analyze profit metrics in real-time. It features a modern dark-themed web dashboard and a fully functional REST API.

---

## Business & Service Logic

To support accurate financial reporting, the application separates standard database updates from core transaction workflows.

### 1. Buying Logic (Restocking Inventory)
When the bookstore owner purchases book inventory from suppliers:
- The book's stock count is incremented by the restocked quantity.
- The book's current wholesale `cost_price` is updated to reflect the new acquisition cost.
- Future customer purchases will calculate profit margins based on this updated cost price.
- This is performed in the web UI via the **Restock** panel on the book's edit page, or programmatically via the REST API member action.

### 2. Selling Logic (POS Checkout)
When a customer purchases books:
- All actions are wrapped in an `ActiveRecord` database transaction inside `SalesService` to ensure consistency.
- The service locks the book records to prevent race conditions.
- Stock availability is verified. If inventory is insufficient, the transaction rolls back and throws an error.
- Book stock levels are reduced.
- The order and individual items are recorded. Crucially, the **unit price** and **cost price** at the exact moment of sale are saved on the `OrderItem` record. This guarantees that historical financial reports (revenue, costs, and profits) remain accurate even if the book's retail price or wholesale cost is changed in the inventory later.

---

## Database Architecture

The system uses a clean relational database schema:

```
+------------+        +---------------+        +-------------+        +--------------+
|  Customer  |------< |     Order     |------< |  OrderItem  | >------|     Book     |
+------------+        +---------------+        +-------------+        +--------------+
| name       |        | customer_id   |        | order_id    |        | title        |
| email (UQ) |        | total_amount  |        | book_id     |        | author       |
+------------+        | profit        |        | quantity    |        | price        |
                      +---------------+        | price       |        | cost_price   |
                                               | cost_price  |        | stock        |
                                               +-------------+        +--------------+
```

1. **Book**: Tracks title, author, retail price, wholesale cost, and current stock.
2. **Customer**: Stores customer profiles (name and unique email address).
3. **Order**: Represents a completed sale, storing the customer reference, total revenue (`total_amount`), and net `profit`.
4. **OrderItem**: Joins orders and books, logging quantity, retail price, and cost price at transaction time.

---

## REST API Documentation

All API endpoints return JSON data and use appropriate HTTP response codes (e.g., `200 OK`, `201 Created`, `422 Unprocessable Entity`, `404 Not Found`).

### Books API

#### 1. List Books
- **Endpoint**: `GET /api/books`
- **Response**: Array of all books.

#### 2. Get Book Details
- **Endpoint**: `GET /api/books/:id`
- **Response**: Single book object.

#### 3. Create Book
- **Endpoint**: `POST /api/books`
- **Request Body**:
  ```json
  {
    "book": {
      "title": "Dune",
      "author": "Frank Herbert",
      "price": 18.50,
      "cost_price": 8.00,
      "stock": 10
    }
  }
  ```

#### 4. Update Book
- **Endpoint**: `PATCH/PUT /api/books/:id`
- **Request Body**: Same fields as creation (all fields optional).

#### 5. Delete Book
- **Endpoint**: `DELETE /api/books/:id`
- **Response**: `24 No Content`.

#### 6. Restock Book (Buying Inventory)
- **Endpoint**: `POST /api/books/:id/restock`
- **Request Body**:
  ```json
  {
    "quantity": 15,
    "cost_price": "7.50"
  }
  ```
- **Response**: Updated book object.

---

### Customers API

#### 1. List Customers
- **Endpoint**: `GET /api/customers`

#### 2. Get Customer Profile
- **Endpoint**: `GET /api/customers/:id`

#### 3. Create Customer
- **Endpoint**: `POST /api/customers`
- **Request Body**:
  ```json
  {
    "customer": {
      "name": "Bruce Wayne",
      "email": "bruce@wayne.co"
    }
  }
  ```

#### 4. Update Customer
- **Endpoint**: `PATCH/PUT /api/customers/:id`

#### 5. Delete Customer
- **Endpoint**: `DELETE /api/customers/:id`

---

### Orders API

#### 1. List Orders
- **Endpoint**: `GET /api/orders`
- **Response**: List of orders, including order line items.

#### 2. Get Order Details
- **Endpoint**: `GET /api/orders/:id`
- **Response**: Detailed order object with order items and nested book metadata.

#### 3. Place Order (Selling Checkout)
- **Endpoint**: `POST /api/orders`
- **Request Body**:
  ```json
  {
    "customer_id": 1,
    "items": [
      {
        "book_id": 4,
        "quantity": 2
      },
      {
        "book_id": 3,
        "quantity": 1
      }
    ]
  }
  ```
- **Response**: Created order object with line items.
- **Error Response** (e.g., if stock is low):
  ```json
  {
    "error": "Insufficient stock for The Hobbit (Available: 0, Requested: 2)"
  }
  ```

---

## Setup Instructions

Follow these steps to set up and run the bookstore application locally:

### Prerequisites
- **Ruby**: Version `3.2.0` or higher (defined in `.ruby-version`)
- **Rails**: Version `8.1.3`
- **SQLite3**: Installed locally

### 1. Install Dependencies
Run bundler to install gems:
```bash
bundle install
```

### 2. Database Migration
Run migrations to set up schema tables:
```bash
bin/rails db:migrate
```

### 3. Load Sample Data (Seeds)
Populate the database with pre-configured books, customers, and orders to test dashboard financial stats:
```bash
bin/rails db:seed
```

### 4. Start the Application
Boot up the local Puma development server:
```bash
bin/rails server
```
Once started, you can access the bookstore owner web dashboard at **http://localhost:3000** or use API testing tools (like cURL or Postman) to connect to **http://localhost:3000/api/**.
