class CreateOrderItems < ActiveRecord::Migration[7.2]
  def change
    create_table :order_items do |t|
      t.references :order, null: false, foreign_key: true, type: :string
      t.string :name, null: false
      t.string :size, null: false
      t.text :added_ingredients, null: false, default: "[]"
      t.text :removed_ingredients, null: false, default: "[]"

      t.timestamps
    end

    add_index :order_items, %i[name size]
  end
end
