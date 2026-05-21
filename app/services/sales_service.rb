class SalesService
  class InsufficientStockError < StandardError; end

  def self.create_order(customer_id:, items:)
    ActiveRecord::Base.transaction do
      total_amount = 0
      total_profit = 0
      order_items_data = []

      items.each do |item|
        book = Book.lock.find(item[:book_id])
        quantity = item[:quantity].to_i

        if book.stock < quantity
          raise InsufficientStockError, "Insufficient stock for #{book.title} (Available: #{book.stock}, Requested: #{quantity})"
        end

        book.update!(stock: book.stock - quantity)

        item_total = book.price * quantity
        item_cost = book.cost_price * quantity
        item_profit = item_total - item_cost

        total_amount += item_total
        total_profit += item_profit

        order_items_data << {
          book: book,
          quantity: quantity,
          price: book.price,
          cost_price: book.cost_price
        }
      end

      order = Order.create!(
        customer_id: customer_id,
        total_amount: total_amount,
        profit: total_profit
      )

      order_items_data.each do |data|
        order.order_items.create!(
          book: data[:book],
          quantity: data[:quantity],
          price: data[:price],
          cost_price: data[:cost_price]
        )
      end

      order
    end
  end
end
