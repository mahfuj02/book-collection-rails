# app/services/faker_generator.rb
class FakerGenerator
  def self.generate_data(count = 20)
    # Generate authors with books
    count.times do
      author = Author.create(
        name: Faker::Book.author,
        biography: Faker::Lorem.paragraphs(number: 3).join("\n\n"),
        birth_date: Faker::Date.between(from: 100.years.ago, to: 20.years.ago)
      )
      
      # Add 3-8 books for each author (more books)
      rand(3..8).times do
        book = Book.create(
          title: Faker::Book.title,
          description: Faker::Lorem.paragraph(sentence_count: 3),
          published_date: Faker::Date.between(from: 50.years.ago, to: Date.today),
          isbn: "FAKER-#{Faker::Number.number(digits: 6)}",
          cover_image_url: nil,
          author: author
        )
        
        # Add genres (2-4 per book)
        rand(2..4).times do
          genre = Genre.find_or_create_by(name: Faker::Book.genre)
          book.genres << genre unless book.genres.include?(genre)
        end
        
        # Add tags (2-5 per book)
        rand(2..5).times do
          tag = Tag.find_or_create_by(name: Faker::Lorem.word)
          book.tags << tag unless book.tags.include?(tag)
        end
        
        # Add more reviews (2-5 per book)
        rand(2..5).times do
          book.reviews.create(
            rating: rand(1..5),
            comment: Faker::Lorem.paragraph,
            user_name: Faker::Internet.username
          )
        end
      end
    end
  end
end