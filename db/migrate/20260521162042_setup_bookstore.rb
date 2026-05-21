class SetupBookstore < ActiveRecord::Migration[8.1]
  def change
    drop_table :products, if_exists: true

    create_table :books do |t|
      t.string :title, null: false
      t.string :author, null: false
      t.decimal :price, precision: 8, scale: 2, null: false
      t.decimal :cost_price, precision: 8, scale: 2, null: false
      t.integer :stock, default: 0, null: false
      t.timestamps
    end

    create_table :customers do |t|
      t.string :name, null: false
      t.string :email, null: false
      t.timestamps
    end

    add_index :customers, :email, unique: true

    create_table :orders do |t|
      t.references :customer, foreign_key: true
      t.decimal :total_amount, precision: 10, scale: 2, null: false
      t.decimal :profit, precision: 10, scale: 2, null: false
      t.timestamps
    end

    create_table :order_items do |t|
      t.references :order, null: false, foreign_key: true
      t.references :book, null: false, foreign_key: true
      t.integer :quantity, null: false
      t.decimal :price, precision: 8, scale: 2, null: false
      t.decimal :cost_price, precision: 8, scale: 2, null: false
      t.timestamps
    end
  end
end
