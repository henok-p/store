class BooksController < ApplicationController
  def index
    @books = Book.all
  end

  def show
    @book = Book.find(params[:id])
  end

  def new
    @book = Book.new
  end

  def create
    @book = Book.new(book_params)
    if @book.save
      redirect_to books_path, notice: "Book created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @book = Book.find(params[:id])
  end

  def update
    @book = Book.find(params[:id])
    if @book.update(book_params)
      redirect_to books_path, notice: "Book updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @book = Book.find(params[:id])
    @book.destroy
    redirect_to books_path, notice: "Book deleted successfully."
  end

  def restock
    @book = Book.find(params[:id])
    quantity = params[:quantity].to_i
    cost_price = params[:cost_price]

    new_stock = @book.stock + quantity
    update_params = { stock: new_stock }
    update_params[:cost_price] = cost_price if cost_price.present?

    if @book.update(update_params)
      redirect_to books_path, notice: "Restocked #{@book.title} successfully."
    else
      redirect_to edit_book_path(@book), alert: "Restock failed."
    end
  end

  private

  def book_params
    params.require(:book).permit(:title, :author, :price, :cost_price, :stock)
  end
end
