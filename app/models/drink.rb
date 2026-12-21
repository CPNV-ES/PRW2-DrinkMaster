class Drink < ApplicationRecord
  has_many :reviews
  has_one_attached :picture, dependent: :purge

  validates :price, :name, :volume, :barcode, presence: true
  validates :price, numericality: {greater_than: 0}

  def to_s
    name
  end
end
