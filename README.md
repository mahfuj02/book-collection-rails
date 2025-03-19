# Book Collection

A Ruby on Rails application for managing and exploring a collection of books from multiple data sources.

## Features

- Browse books, authors, and genres
- View detailed information about books including reviews
- Search across all content
- Responsive design for mobile and desktop

## Data Sources

This application uses data from four different sources:
1. **Open Library API** - Fetches book information
2. **JSON File** - Imports author biographical data
3. **CSV File** - Imports review data
4. **Faker Gem** - Generates additional sample data

## Models

- **Book** - Core book information
- **Author** - Author details and biography
- **Genre** - Book categories
- **Tag** - Additional book classification
- **Review** - User reviews and ratings

## Technologies Used

- Ruby on Rails
- SQLite database
- Bootstrap for responsive UI
- Will Paginate for pagination
- HTTParty for API integration

## Getting Started

1. Clone the repository
2. Run `bundle install`
3. Run `rails db:migrate`
4. Run `rails db:seed` to populate the database
5. Start the server with `rails server`
6. Visit `http://localhost:3000` in your browser

## Screenshots

[Add screenshots here]

## License

This project is open source and available under the [MIT License](LICENSE).