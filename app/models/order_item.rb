class OrderItem < ApplicationRecord
  belongs_to :order
  belongs_to :book

  validates :quantity, presence: true, numericality: { only_integer: true, greater_than: 0 }
  validates :price, :cost_price, presence: true, numericality: { greater_than_or_equal_to: 0 }
end
