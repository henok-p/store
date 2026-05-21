class OrdersController < ApplicationController
  def index
    @orders = Order.includes(:customer).order(created_at: :desc)
  end

  def show
    @order = Order.includes(:customer, order_items: :book).find(params[:id])
  end
end
