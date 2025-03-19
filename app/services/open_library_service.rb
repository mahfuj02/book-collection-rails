# app/services/open_library_service.rb
require 'httparty'

class OpenLibraryService
  BASE_URL = "https://openlibrary.org"

  def self.import_books(search_term, limit = 10)
    response = HTTParty.get("#{BASE_URL}/search.json?q=#{search_term}&limit=#{limit}")
    
    if response.success?
      books_data = JSON.parse(response.body)["docs"]
      
      books_data.each do |book_data|
        # Find or create author
        author_name = book_data["author_name"]&.first
        next unless author_name.present?
        
        author = Author.find_or_create_by(name: author_name)
        
        # Get ISBN if available
        isbn = book_data["isbn"]&.first
        
        # Create book if it doesn't exist
        next if isbn.present? && Book.exists?(isbn: isbn)
        
        book = Book.create(
          title: book_data["title"],
          description: "Imported from Open Library",
          published_date: book_data["first_publish_year"],
          isbn: isbn,
          cover_image_url: book_data["cover_i"] ? "https://covers.openlibrary.org/b/id/#{book_data["cover_i"]}-L.jpg" : nil,
          author: author
        )
        
        # Add subjects as genres if available
        if book_data["subject"].present?
          book_data["subject"].first(3).each do |subject|
            genre = Genre.find_or_create_by(name: subject)
            book.genres << genre unless book.genres.include?(genre)
          end
        end
      end
      
      true
    else
      puts "Error fetching data from Open Library API: #{response.code}"
      false
    end
  end
end