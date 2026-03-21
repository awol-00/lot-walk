class CreateSettings < ActiveRecord::Migration[8.1]
  def change
    create_table :settings do |t|
      t.string :store_name
      t.integer :default_template_id

      t.timestamps
    end
  end
end
