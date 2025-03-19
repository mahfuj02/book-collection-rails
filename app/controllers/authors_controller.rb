# app/controllers/authors_controller.rb
class AuthorsController < ApplicationController
  def index
    @authors = Author.paginate(page: params[:page], per_page: 12)
  end
  
  def show
    @author = Author.find(params[:id])
    @books = @author.books.paginate(page: params[:page], per_page: 6)
  end
end