class CreateOrders < ActiveRecord::Migration[8.1]
  def change
    create_table :orders do |t|
      t.references :user, null: false, foreign_key: true
      t.string :status
      t.decimal :total
      t.string :email
      t.string :phone
      t.text :address
      t.string :payment_reference

      t.timestamps
    end
  end
end
