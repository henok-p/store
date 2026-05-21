class Order < ApplicationRecord
  belongs_to :customer, optional: true
  has_many :order_items, dependent: :destroy
  has_many :books, through: :order_items

  validates :total_amount, :profit, presence: true, numericality: { greater_than_or_equal_to: 0 }
end
