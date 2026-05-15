class OrderPriceCalculator
  Result = Struct.new(
    :item_prices,
    :subtotal,
    :promotion_discount,
    :discount_percent,
    :discount_amount,
    :total,
    keyword_init: true
  )

  ItemPrice = Struct.new(
    :item,
    :base_component,
    :extras_component,
    :total,
    keyword_init: true
  )

  def initialize(order, catalog: PizzaCatalog)
    @order = order
    @catalog = catalog
  end

  def call
    item_prices = order.order_items.map { |item| calculate_item_price(item) }
    subtotal = item_prices.sum(&:total)
    promotion_discount = calculate_promotion_discount(item_prices)
    discounted_subtotal = subtotal - promotion_discount
    discount_percent = catalog.discount_percent(order.discount_code)
    discount_amount = discounted_subtotal * (discount_percent / 100)

    Result.new(
      item_prices: item_prices,
      subtotal: subtotal,
      promotion_discount: promotion_discount,
      discount_percent: discount_percent,
      discount_amount: discount_amount,
      total: discounted_subtotal - discount_amount
    )
  end

  private

  attr_reader :order, :catalog

  def calculate_item_price(item)
    multiplier = catalog.size_multiplier(item.size)
    base_component = catalog.pizza_base_price(item.name) * multiplier
    extras_component = item.added_ingredients.sum do |ingredient_name|
      catalog.ingredient_price(ingredient_name) * multiplier
    end

    ItemPrice.new(
      item: item,
      base_component: base_component,
      extras_component: extras_component,
      total: base_component + extras_component
    )
  end

  def calculate_promotion_discount(item_prices)
    order.promotion_codes.uniq.sum do |code|
      promotion = catalog.promotion(code)
      next 0.to_d unless promotion

      matching_base_prices = item_prices
        .select do |item_price|
          item_price.item.name == promotion.fetch("target") &&
            item_price.item.size == promotion.fetch("target_size")
        end
        .map(&:base_component)

      from = promotion.fetch("from").to_i
      to = promotion.fetch("to").to_i
      free_count = (matching_base_prices.size / from) * (from - to)

      matching_base_prices.first(free_count).sum
    end
  end
end
