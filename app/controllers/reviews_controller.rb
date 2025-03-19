# app/controllers/reviews_controller.rb
class ReviewsController < ApplicationController
  def create
    @book = Book.find(params[:book_id])
    @review = @book.reviews.new(review_params)
    
    if @review.save
      redirect_to book_path(@book), notice: 'Review was successfully added.'
    else
      redirect_to book_path(@book), alert: 'Failed to add review.'
    end
  end
  
  private
  
  def review_params
    params.require(:review).permit(:rating, :comment, :user_name)
  end
end