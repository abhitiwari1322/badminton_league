class Game < ApplicationRecord
  belongs_to :player1, class_name: "Player"
  belongs_to :player2, class_name: "Player"
  belongs_to :winner, class_name: "Player", optional: true

  enum :status, { pending: 0, completed: 1, cancelled: 2 }

  validate :players_must_be_different

  scope :for_player, ->(player_id) {
    where("player1_id = ? OR player2_id = ?", player_id, player_id)
  }

  private

  def players_must_be_different
    errors.add(:player2_id, "must be different") if player1_id == player2_id
  end
end