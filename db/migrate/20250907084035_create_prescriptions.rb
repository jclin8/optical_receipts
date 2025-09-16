class CreatePrescriptions < ActiveRecord::Migration[8.0]
  def change
    create_table :prescriptions do |t|
      t.references :customer, null: false, foreign_key: true
      t.string :rx_number
      t.string :pg_number
      t.string :so_number
      t.integer :dominant_eye
      t.jsonb :unaided_va
      t.jsonb :current_rx
      t.jsonb :subjective_rx
      t.jsonb :final_rx
      t.jsonb :position_of_wear
      t.jsonb :final_cl_rx

      t.timestamps
    end
  end
end
