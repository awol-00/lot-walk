class CreateAudits < ActiveRecord::Migration[8.1]
  def change
    create_table :audits do |t|
      t.string :name, null: false
      t.date :audit_date, null: false
      t.string :status, default: "in_progress"
      t.string :created_by
      t.references :audit_template, foreign_key: true

      t.timestamps
    end
  end
end
