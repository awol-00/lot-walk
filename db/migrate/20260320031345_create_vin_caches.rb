class CreateVinCaches < ActiveRecord::Migration[8.1]
  def change
    create_table :vin_caches do |t|
      t.string :vin, null: false
      t.string :year
      t.string :make
      t.string :vehicle_model
      t.string :trim

      t.timestamps
    end

    add_index :vin_caches, :vin, unique: true
  end
end
