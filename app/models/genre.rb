# app/models/genre.rb
class Genre < ApplicationRecord
    has_and_belongs_to_many :books
    
    validates :name, presence: true, uniqueness: true
  end