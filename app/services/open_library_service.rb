# app/services/open_library_service.rb
class OpenLibraryService
  BASE_URL = "https://openlibrary.org"

  def self.import_books(search_term, limit = 10)
    response = HTTParty.get("#{BASE_URL}/search.json?q=#{search_term}&limit=#{limit}")
    
    if response.success?
      books_data = JSON.parse(response.body)["docs"]
      imported_count = 0
      
      books_data.each do |book_data|
        # Find or create author
        author_name = book_data["author_name"]&.first
        next unless author_name.present?
        
        author = Author.find_or_create_by(name: author_name)
        
        # Skip if the book already exists with the same title and author
        next if Book.exists?(title: book_data["title"], author_id: author.id)
        
        # Create book
        book = Book.create(
          title: book_data["title"],
          description: book_data["description"] || "Imported from Open Library API",
          published_date: book_data["first_publish_year"],
          isbn: book_data["isbn"]&.first,
          cover_image_url: book_data["cover_i"] ? "https://covers.openlibrary.org/b/id/#{book_data["cover_i"]}-L.jpg" : nil,
          author: author
        )
        
        # Add subjects as genres
        if book_data["subject"].present?
          book_data["subject"].first(3).each do |subject|
            genre = Genre.find_or_create_by(name: subject)
            book.genres << genre unless book.genres.include?(genre)
          end
        end
        
        imported_count += 1
      end
      
      puts "Imported #{imported_count} books for search term '#{search_term}'"
      imported_count
    else
      puts "Error fetching data from Open Library API: #{response.code}"
      0
    end
  end
end