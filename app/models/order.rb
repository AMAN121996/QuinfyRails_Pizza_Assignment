class Order < ApplicationRecord
  enum :state, { open: "OPEN", completed: "COMPLETED" }, validate: true

  has_many :order_items, dependent: :destroy

  serialize :promotion_codes, coder: JSON

  validates :placed_at, presence: true

  scope :open_only, -> { where(state: states.fetch(:open)) }

  def promotion_codes
    super || []
  end
end
