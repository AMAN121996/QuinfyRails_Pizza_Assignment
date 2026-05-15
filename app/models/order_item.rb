class OrderItem < ApplicationRecord
  belongs_to :order

  serialize :added_ingredients, coder: JSON
  serialize :removed_ingredients, coder: JSON

  validates :name, presence: true
  validates :size, presence: true
  validates :name, inclusion: { in: ->(_record) { PizzaCatalog.available_pizzas } }
  validates :size, inclusion: { in: ->(_record) { PizzaCatalog.available_sizes } }

  def added_ingredients
    super || []
  end

  def removed_ingredients
    super || []
  end
end
