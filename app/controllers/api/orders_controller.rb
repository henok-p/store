class Api::OrdersController < Api::ApiController
  def index
    orders = Order.all
    render json: orders.as_json(include: :order_items)
  end

  def show
    order = Order.find(params[:id])
    render json: order.as_json(include: { order_items: { include: { book: { only: [:id, :title, :author] } } } })
  end

  def create
    order = SalesService.create_order(
      customer_id: params[:customer_id],
      items: params[:items] || []
    )
    render json: order.as_json(include: :order_items), status: :created
  end
end
