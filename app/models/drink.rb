class Drink < ApplicationRecord
  has_many :reviews

  validates :price, :name, :volume, :barcode, presence: true
  validates :price, numericality: {greater_than: 0}

  def to_s
    name
  end
end
