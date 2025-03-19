# app/controllers/genres_controller.rb
class GenresController < ApplicationController
  def index
    @genres = Genre.all
  end
  
  def show
    @genre = Genre.find(params[:id])
    @books = @genre.books.includes(:author).paginate(page: params[:page], per_page: 12)
  end
end