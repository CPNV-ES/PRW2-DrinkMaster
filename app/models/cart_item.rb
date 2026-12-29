class CartItem < ApplicationRecord
  belongs_to :cart
  belongs_to :drink

  validates :quantity, numericality: { integer: true, greater_than: 0 }, on: :update

  def price
    (quantity || 0) * (drink&.price || 0)
  end
end
