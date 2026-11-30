class AddSpendToTickets < ActiveRecord::Migration[8.1]
  def change
    add_column :tickets, :model_calls, :integer
    add_column :tickets, :tokens, :integer
    add_column :tickets, :cost, :decimal, precision: 10, scale: 6
  end
end
