class CreatePurchaseRequests < ActiveRecord::Migration[8.1]
  def change
    create_table :purchase_requests do |t|
      t.string :request_code
      t.string :title
      t.string :requester_name
      t.references :department, null: false, foreign_key: true
      t.references :currency, null: false, foreign_key: true
      t.decimal :amount
      t.string :status

      t.timestamps
    end
  end
end
