class DashboardController < ApplicationController
  def index
    @total_revenue = Order.sum(:total_amount)
    @total_profit = Order.sum(:profit)
    @total_stock = Book.sum(:stock)
    @total_orders = Order.count

    @low_stock_books = Book.where("stock < ?", 5)
    @top_books = Book.joins(:order_items)
                     .select("books.*, SUM(order_items.quantity) as sold_qty, SUM(order_items.quantity * (order_items.price - order_items.cost_price)) as book_profit")
                     .group("books.id")
                     .order("sold_qty DESC")
                     .limit(5)

    @recent_orders = Order.includes(:customer).order(created_at: :desc).limit(5)
  end
end
