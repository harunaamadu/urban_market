class AddIndexesToStoreTables < ActiveRecord::Migration[8.1]
  def change
    add_index :products, :slug, unique: true

    add_index :categories, :slug, unique: true

    add_index :orders, :status

    add_index :orders, :payment_reference,
              unique: true,
              where: "payment_reference IS NOT NULL"
  end
end
