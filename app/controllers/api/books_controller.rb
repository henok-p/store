class Api::BooksController < Api::ApiController
  def index
    books = Book.all
    render json: books
  end

  def show
    book = Book.find(params[:id])
    render json: book
  end

  def create
    book = Book.create!(book_params)
    render json: book, status: :created
  end

  def update
    book = Book.find(params[:id])
    book.update!(book_params)
    render json: book
  end

  def destroy
    book = Book.find(params[:id])
    book.destroy!
    head :no_content
  end

  def restock
    book = Book.find(params[:id])
    quantity = params[:quantity].to_i
    cost_price = params[:cost_price]

    new_stock = book.stock + quantity
    update_params = { stock: new_stock }
    update_params[:cost_price] = cost_price if cost_price.present?

    book.update!(update_params)
    render json: book
  end

  private

  def book_params
    params.require(:book).permit(:title, :author, :price, :cost_price, :stock)
  end
end
