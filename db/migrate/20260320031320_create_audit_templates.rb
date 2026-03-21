class CreateAuditTemplates < ActiveRecord::Migration[8.1]
  def change
    create_table :audit_templates do |t|
      t.string :name, null: false
      t.boolean :q1_active, default: true
      t.boolean :q2_active, default: true
      t.boolean :q3_active, default: true
      t.boolean :q4_active, default: true
      t.boolean :q5_active, default: false
      t.boolean :q6_active, default: false
      t.boolean :q7_active, default: true
      t.boolean :q8_active, default: true

      t.timestamps
    end
  end
end
