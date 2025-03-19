# app/controllers/search_controller.rb
class SearchController < ApplicationController
  def index
    @query = params[:q]
    
    if @query.present?
      @books = Book.where("title LIKE ? OR description LIKE ?", "%#{@query}%", "%#{@query}%")
                   .includes(:author, :genres)
                   .paginate(page: params[:page], per_page: 12)
      
      @authors = Author.where("name LIKE ?", "%#{@query}%")
                      .paginate(page: params[:page], per_page: 12)
                      
      @genres = Genre.where("name LIKE ?", "%#{@query}%")
    else
      @books = []
      @authors = []
      @genres = []
    end
  end
end