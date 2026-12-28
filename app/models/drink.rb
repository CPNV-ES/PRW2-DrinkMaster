class Drink < ApplicationRecord
  has_many :reviews
  has_one_attached :picture, dependent: :purge
  has_and_belongs_to_many :favoriters, class_name: 'User'

  validates :price, :name, :volume, :barcode, presence: true
  validates :price, numericality: {greater_than: 0}

  def to_s
    name
  end
end
