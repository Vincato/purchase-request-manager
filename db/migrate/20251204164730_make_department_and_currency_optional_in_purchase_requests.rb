class MakeDepartmentAndCurrencyOptionalInPurchaseRequests < ActiveRecord::Migration[7.1]
  def change
    change_column_null :purchase_requests, :department_id, true
    change_column_null :purchase_requests, :currency_id,   true
  end
end