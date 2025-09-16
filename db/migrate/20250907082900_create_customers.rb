class CreateCustomers < ActiveRecord::Migration[8.0]
  def change
    create_table :customers do |t|
      t.string :name, null: false
      t.string :ic_number
      t.string :reference_no
      t.string :phone
      t.date   :date_of_birth
      t.integer :status, default: 1 # [:inactive, :active, :archived]

      t.timestamps
    end
  end
end
