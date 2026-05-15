class PizzaCatalog
  class << self
    def size_multiplier(size)
      config.fetch("size_multipliers").fetch(size).to_d
    end

    def pizza_base_price(pizza_name)
      config.fetch("pizzas").fetch(pizza_name).to_d
    end

    def ingredient_price(ingredient_name)
      config.fetch("ingredients").fetch(ingredient_name).to_d
    end

    def promotion(code)
      config.fetch("promotions", {}).fetch(code, nil)
    end

    def discount_percent(code)
      return 0.to_d if code.blank?

      discount = config.fetch("discounts", {}).fetch(code, nil)
      return 0.to_d unless discount

      discount.fetch("deduction_in_percent", 0).to_d
    end

    def available_sizes
      config.fetch("size_multipliers").keys
    end

    def available_pizzas
      config.fetch("pizzas").keys
    end

    private

    def config
      @config ||= YAML.safe_load(
        File.read(Rails.root.join("data/config.yml")),
        permitted_classes: [],
        aliases: false
      )
    end
  end
end
