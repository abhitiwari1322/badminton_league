class Player < ApplicationRecord
  has_many :games_as_player1, class_name: "Game", foreign_key: "player1_id"
  has_many :games_as_player2, class_name: "Game", foreign_key: "player2_id"
  has_many :wins, class_name: "Game", foreign_key: "winner_id"
  validates :name, presence: true
  validates :name, uniqueness: true


#   scope :wins, -> { where(id: wins.pluck(:winner_id)) }
  scope :losses, -> { where(id: games_as_player1.where.not(winner_id: id).pluck(:player2_id) + games_as_player2.where.not(winner_id: id).pluck(:player1_id)) }
end