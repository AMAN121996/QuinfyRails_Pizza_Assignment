class CreateOrders < ActiveRecord::Migration[7.2]
  def change
    create_table :orders, id: :string do |t|
      t.string :state, null: false, default: "OPEN"
      t.datetime :placed_at, null: false
      t.text :promotion_codes, null: false, default: "[]"
      t.string :discount_code

      t.timestamps
    end

    add_index :orders, :state
    add_index :orders, :placed_at
  end
end
