class CheckoutController < ApplicationController
  def new
    @customers = Customer.all
    @books = Book.where("stock > 0")
  end

  def create
    customer_id = params[:customer_id]
    quantities = params[:quantities] || {}

    items = []
    quantities.each do |book_id, qty|
      quantity = qty.to_i
      if quantity > 0
        items << { book_id: book_id.to_i, quantity: quantity }
      end
    end

    if items.empty?
      redirect_to new_checkout_path, alert: "Please select at least one book to purchase."
      return
    end

    begin
      @order = SalesService.create_order(customer_id: customer_id, items: items)
      redirect_to order_path(@order), notice: "Order placed successfully!"
    rescue SalesService::InsufficientStockError => e
      redirect_to new_checkout_path, alert: e.message
    rescue => e
      redirect_to new_checkout_path, alert: "Failed to place order: #{e.message}"
    end
  end
end
