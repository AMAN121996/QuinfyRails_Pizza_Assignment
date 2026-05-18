class OrdersController < ApplicationController
  def index
    @orders = Order
      .open_only
      .includes(:order_items)
      .order(placed_at: :desc)

    @pricing_by_order_id = @orders.to_h do |order|
      [ order.id, OrderPriceCalculator.new(order).call ]
    end
  end

  def update
    order = Order.find(params[:id])
    order.update!(state: :completed)

    redirect_to orders_path, notice: "Order marked as completed"
  end
end
