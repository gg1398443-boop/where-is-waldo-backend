class CreateLevels < ActiveRecord::Migration[8.1]
  def change
    create_table :levels do |t|
      t.string :name
      t.integer :location_x
      t.integer :location_y

      t.timestamps
    end
  end
end
