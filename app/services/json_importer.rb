
# app/services/json_importer.rb
require 'json'

class JsonImporter
  def self.import_authors(file_path)
    authors = JSON.parse(File.read(file_path))
    authors.each do |author_data|
      Author.find_or_create_by(
        name: author_data['name'],
        biography: author_data['biography'],
        birth_date: author_data['birth_date']
      )
    end
  end
end