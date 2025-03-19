# db/seeds.rb
puts "Clearing existing data..."
Review.destroy_all
Book.destroy_all
Author.destroy_all
Genre.destroy_all
Tag.destroy_all

# Make sure we have the required directories
FileUtils.mkdir_p('lib/assets/data') unless Dir.exist?('lib/assets/data')

# DATA SOURCE 1: Open Library API
# db/seeds.rb

# Import a wider variety of books (40+ books)
popular_genres = [
  "fantasy", "science fiction", "mystery", "thriller", 
  "romance", "historical fiction", "biography", 
  "non-fiction", "classic", "children"
]

puts "Importing books from Open Library API (Data Source 1)..."
total_imported = 0
popular_genres.each do |genre|
  puts "  Searching for '#{genre}'..."
  count = OpenLibraryService.import_books(genre, 5) # Import 5 books per genre
  total_imported += count
end

puts "Total books imported from Open Library API: #{total_imported}"
# DATA SOURCE 2: JSON File for Authors
puts "Creating JSON author data file..."
json_file_path = 'lib/assets/data/authors.json'

# Create the JSON file if it doesn't exist
unless File.exist?(json_file_path)
  authors_data = [
    {
      "name": "J.R.R. Tolkien",
      "biography": "John Ronald Reuel Tolkien was an English writer, poet, philologist, and academic. He was the author of the high fantasy works The Hobbit and The Lord of the Rings.",
      "birth_date": "1892-01-03"
    },
    {
      "name": "Agatha Christie",
      "biography": "Dame Agatha Mary Clarissa Christie was an English writer known for her 66 detective novels and 14 short story collections.",
      "birth_date": "1890-09-15"
    },
    {
      "name": "Virginia Woolf",
      "biography": "Adeline Virginia Woolf was an English writer, considered one of the most important modernist 20th-century authors.",
      "birth_date": "1882-01-25"
    }
  ]
  
  File.write(json_file_path, JSON.pretty_generate(authors_data))
end

puts "Importing authors from JSON file..."
JsonImporter.import_authors(json_file_path)

# Create a book for each imported author from JSON that doesn't have books yet
Author.where(name: ["J.R.R. Tolkien", "Agatha Christie", "Virginia Woolf"]).each do |author|
  next if author.books.any?
  
  book = Book.create!(
    title: "#{author.name}'s Famous Work",
    description: "A book by #{author.name} imported from JSON data source",
    published_date: Date.today - rand(1000..5000),
    isbn: "JSON-#{rand(10000..99999)}",
    author: author
  )
  
  # Add some genres
  ["Fiction", "Literature"].sample(1).each do |genre_name|
    genre = Genre.find_or_create_by(name: genre_name)
    book.genres << genre
  end
end

# DATA SOURCE 3: CSV File for Reviews
puts "Creating CSV review data file..."
csv_file_path = 'lib/assets/data/reviews.csv'

# Create the CSV file if it doesn't exist
unless File.exist?(csv_file_path)
  reviews_data = [
    "book_title,rating,user_name,comment",
    "The Hobbit,5,fantasy_fan,\"An absolute classic! The world-building is incredible.\"",
    "Murder on the Orient Express,4,mystery_lover,\"Christie at her best. The twist ending was perfect.\"",
    "To the Lighthouse,5,literature_prof,\"Woolf's masterpiece of modernist fiction.\""
  ]
  
  File.write(csv_file_path, reviews_data.join("\n"))
end

puts "Importing reviews from CSV file..."
CsvImporter.import_reviews(csv_file_path)

# DATA SOURCE 4: Faker
# In seeds.rb, increase the number of faker-generated records
puts "Generating data with Faker..."
FakerGenerator.generate_data(20) # Increased from 5 to 20

puts "Database seeded with:"
puts "  #{Book.count} books"
puts "  #{Author.count} authors"
puts "  #{Genre.count} genres" 
puts "  #{Tag.count} tags"
puts "  #{Review.count} reviews"