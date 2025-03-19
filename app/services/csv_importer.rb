# app/services/csv_importer.rb
require 'csv'

class CsvImporter
  def self.import_reviews(file_path)
    CSV.foreach(file_path, headers: true) do |row|
      book = Book.find_by(title: row['book_title'])
      next unless book
      
      Review.create(
        book: book,
        rating: row['rating'],
        user_name: row['user_name'],
        comment: row['comment']
      )
    end
  end
end