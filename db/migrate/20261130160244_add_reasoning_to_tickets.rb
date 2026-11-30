class AddReasoningToTickets < ActiveRecord::Migration[8.1]
  def change
    add_column :tickets, :reasoning, :text
  end
end
