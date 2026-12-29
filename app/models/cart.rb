class Cart < ApplicationRecord
  belongs_to :user, optional: true
  has_many :cart_items

  def price
    cart_items.sum(&:price)
  end
end
