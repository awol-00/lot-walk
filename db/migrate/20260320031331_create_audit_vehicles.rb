class CreateAuditVehicles < ActiveRecord::Migration[8.1]
  def change
    create_table :audit_vehicles do |t|
      t.references :audit, null: false, foreign_key: true
      t.string :vin, null: false
      t.string :year
      t.string :make
      t.string :model
      t.string :trim
      t.string :stock_number
      t.string :status, default: "not_found"
      t.text :notes
      t.string :source, default: "gl"
      t.string :q1_answer
      t.string :q2_answer
      t.string :q3_answer
      t.string :q4_answer
      t.text :q4_notes
      t.string :q5_answer
      t.string :q6_answer
      t.string :q7_answer
      t.text :q8_notes
      t.string :not_found_reason

      t.timestamps
    end

    add_index :audit_vehicles, [:audit_id, :vin], unique: true
  end
end
