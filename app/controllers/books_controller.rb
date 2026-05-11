class BooksController < ApplicationController
  def index
    books = Book.all
    render json: books
  end

  def show
    book = Book.find_by(id: params[:id])

    if book
    render json: book
    else
      render json: { error: "Book not found" }, status: :not_found
    end
  end

  def create
    book = Book.new(book_params)

    if book.save
      render json: book, status: :created
    else
      render json: { errors: book.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    book = Book.find_by(id: params[:id])

    if book.nil?
      render json: { error: "Book not found" }, status: :not_found
    elsif book.update(book_params)
      render json: book, status: :ok
    else
      render json: { errors: book.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    book = Book.find_by(id: params[:id])

    if book.nil?
      render json: { error: "Book not found" }, status: :not_found
    else book.destroy
      render json: { message: "Book successfully deleted" }, status: :ok
    end
  end

  private

  def book_params
    params.require(:book).permit(:title, :author, :date_of_publication)
  end
end
