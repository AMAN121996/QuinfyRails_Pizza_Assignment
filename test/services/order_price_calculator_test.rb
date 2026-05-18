require "test_helper"

class OrderPriceCalculatorTest < ActiveSupport::TestCase
  test "calculates full order total with promotion and discount" do
    order = Order.create!(
      id: "promo-order",
      state: "OPEN",
      placed_at: Time.current,
      promotion_codes: [ "2FOR1" ],
      discount_code: "SAVE5"
    )

    order.order_items.create!(name: "Salami", size: "Medium", added_ingredients: [ "Onions" ], removed_ingredients: [ "Cheese" ])
    order.order_items.create!(name: "Salami", size: "Small", added_ingredients: [], removed_ingredients: [])
    order.order_items.create!(name: "Salami", size: "Small", added_ingredients: [], removed_ingredients: [])
    order.order_items.create!(name: "Salami", size: "Small", added_ingredients: [], removed_ingredients: [])
    order.order_items.create!(name: "Salami", size: "Small", added_ingredients: [ "Olives" ], removed_ingredients: [])

    result = OrderPriceCalculator.new(order).call

    assert_equal BigDecimal("25.55"), result.subtotal
    assert_equal BigDecimal("8.4"), result.promotion_discount
    assert_equal BigDecimal("5"), result.discount_percent
    assert_in_delta BigDecimal("16.2925"), result.total, BigDecimal("0.0001")
  end

  test "charges extras with the pizza size multiplier" do
    order = Order.create!(
      id: "extra-order",
      state: "OPEN",
      placed_at: Time.current,
      promotion_codes: [],
      discount_code: nil
    )

    item = order.order_items.create!(
      name: "Margherita",
      size: "Large",
      added_ingredients: [ "Cheese", "Olives" ],
      removed_ingredients: [ "Onions" ]
    )

    result = OrderPriceCalculator.new(order).call
    item_total = result.item_prices.find { |price| price.item.id == item.id }.total

    # Base: 5 * 1.3 = 6.5, extras: (2 + 2.5) * 1.3 = 5.85
    assert_equal BigDecimal("12.35"), item_total
  end
end
