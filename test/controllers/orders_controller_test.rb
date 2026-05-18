require "test_helper"

class OrdersControllerTest < ActionDispatch::IntegrationTest
  test "index lists only open orders" do
    open_order = Order.create!(id: "open-order", state: "OPEN", placed_at: Time.current)
    open_order.order_items.create!(name: "Tonno", size: "Large")

    completed_order = Order.create!(id: "completed-order", state: "COMPLETED", placed_at: Time.current)
    completed_order.order_items.create!(name: "Salami", size: "Small")

    get orders_path

    assert_response :success
    assert_includes response.body, "open-order"
    assert_not_includes response.body, "completed-order"
  end

  test "update marks the order as completed" do
    order = Order.create!(id: "pending-order", state: "OPEN", placed_at: Time.current)

    patch order_path(order)

    assert_redirected_to orders_path
    assert_equal "completed", order.reload.state
  end
end
