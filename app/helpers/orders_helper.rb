module OrdersHelper
  def money(amount)
    number_to_currency(amount, unit: "€", precision: 2)
  end

  def item_details(item)
    parts = [ "#{item.name} (#{item.size})" ]

    if item.added_ingredients.any?
      parts << "Add: #{item.added_ingredients.join(', ')}"
    end

    if item.removed_ingredients.any?
      parts << "Remove: #{item.removed_ingredients.join(', ')}"
    end

    parts.join(" | ")
  end
end
