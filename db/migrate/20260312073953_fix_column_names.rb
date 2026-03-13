class FixColumnNames < ActiveRecord::Migration[8.1]
  def change
     rename_column :expenses, :Amount, :amount
     rename_column :expenses, :Category, :category
     rename_column :expenses, :Date, :date
  end
end
