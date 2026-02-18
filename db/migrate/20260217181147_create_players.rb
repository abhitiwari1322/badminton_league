class CreatePlayers < ActiveRecord::Migration[8.0]
  def up
    create_table :players do |t|
      t.string :name
      t.string :country
      t.string :gender

      t.timestamps
    end
    add_index :players, :name, unique: true
  end

  def down
    drop_table :players
  end
end

