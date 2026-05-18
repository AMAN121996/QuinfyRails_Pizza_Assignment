require "json"

OrderItem.delete_all
Order.delete_all

orders_path = Rails.root.join("data/orders.json")
orders = JSON.parse(File.read(orders_path))

orders.each do |payload|
  order = Order.create!(
    id: payload.fetch("id"),
    state: payload.fetch("state"),
    placed_at: Time.iso8601(payload.fetch("createdAt")),
    promotion_codes: payload.fetch("promotionCodes", []),
    discount_code: payload["discountCode"]
  )

  payload.fetch("items").each do |item_payload|
    order.order_items.create!(
      name: item_payload.fetch("name"),
      size: item_payload.fetch("size"),
      added_ingredients: item_payload.fetch("add", []),
      removed_ingredients: item_payload.fetch("remove", [])
    )
  end
end

puts "Seeded #{Order.count} orders and #{OrderItem.count} items."
