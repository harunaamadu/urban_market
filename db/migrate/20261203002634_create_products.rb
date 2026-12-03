
class CreateProducts < ActiveRecord::Migration[8.1]
  def change
    create_table :products do |t|
      t.string :name, null: false
      t.string :slug, null: false
      t.text :description

      t.decimal :price, precision: 12, scale: 2,
                       null: false

      t.integer :stock, default: 0, null: false

      t.references :category,
                   null: true,
                   foreign_key: true

      t.boolean :featured, default: false, null: false
      t.boolean :published, default: false, null: false

      t.timestamps
    end
  end
end
