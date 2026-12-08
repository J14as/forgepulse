class CreateMachines < ActiveRecord::Migration[8.1]
  def change
    create_table :machines do |t|
      t.string :name
      t.string :serial_number
      t.integer :status, default: 0, null: false
      t.string :location

      t.timestamps
    end
  end
end
