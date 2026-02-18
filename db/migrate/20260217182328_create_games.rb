class CreateGames < ActiveRecord::Migration[8.0]
  def up
    create_table :games do |t|
      t.references :player1, null: false, foreign_key: { to_table: :players }
      t.references :player2, null: false, foreign_key: { to_table: :players }

      t.integer :player1_score
      t.integer :player2_score

      t.references :winner, foreign_key: { to_table: :players }

      t.integer :status, default: 0, null: false
      t.datetime :event_date

      t.timestamps
    end
  end

  def down
    drop_table :games
  end
end
