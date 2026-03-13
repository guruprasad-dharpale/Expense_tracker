class CreateExpenses < ActiveRecord::Migration[8.1]
  def change
    create_table :expenses do |t|
      t.string :title
      t.integer :Amount
      t.string :Category
      t.date :Date

      t.timestamps
    end
  end
end
