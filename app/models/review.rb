class Review < ApplicationRecord
  belongs_to :author, class_name: 'User'
  belongs_to :drink

  validates :rating, numericality: 1..5
end
