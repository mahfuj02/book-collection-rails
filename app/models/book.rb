# app/models/book.rb
class Book < ApplicationRecord
  belongs_to :author
  has_many :reviews, dependent: :destroy
  has_and_belongs_to_many :genres
  has_and_belongs_to_many :tags
  
  validates :title, presence: true
  
  def self.search(query)
    if query.present?
      where("title ILIKE ? OR description ILIKE ?", "%#{query}%", "%#{query}%")
    else
      all
    end
  end

  def average_rating
    reviews.average(:rating)&.round(1) || 0
  end
end