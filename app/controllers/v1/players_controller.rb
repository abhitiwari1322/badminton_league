class V1::PlayersController < ApplicationController
  before_action :set_player, only: [:show, :edit, :update, :destroy]
  before_action :check_unique_name_for_create, only: [:create]
  before_action :check_unique_name_for_update, only: [:update]

  def index
    @players = Player.all
  end
  def show

    @games = @player.games_as_player1 + @player.games_as_player2
    @wins = @player.wins
  end
  def edit

  end
  def create
    return if performed?
    @player = Player.new(player_params)

    if @player.save
      respond_to do |format|
        format.html { redirect_to v1_players_path, notice: "Player created successfully." }
        format.json { render json: @player, status: :ok }
      end
    else
      respond_to do |format|
        format.html do
          @players = Player.all
          flash.now[:alert] = @player.errors.full_messages.to_sentence
          render :index, status: :unprocessable_entity
        end
        format.json { render json: @player.errors, status: :unprocessable_entity }
      end
    end
  end
  def update

    return if performed?
    if @player.update(player_params)
      respond_to do |format|
        format.html { redirect_to v1_player_path(@player), notice: "Player updated successfully." }
        format.json { render json: @player, status: :ok }
      end
    else
      respond_to do |format|
        format.html do
          flash.now[:alert] = @player.errors.full_messages.to_sentence
          render :edit, status: :unprocessable_entity
        end
        format.json { render json: @player.errors, status: :unprocessable_entity }
      end
    end
  end
  def destroy
    @player = Player.find(params[:id])
    if @player.destroy
      render json: { message: "Player deleted successfully" }, status: :ok
    else
      render json: @player.errors, status: :unprocessable_entity
    end
  end
  private
  def set_player
    @player = Player.find(params[:id])
  end

  def check_unique_name_for_create
    return unless params[:player] && params[:player][:name].present?
    if Player.exists?(name: params[:player][:name])
      @player = Player.new(player_params)
      @player.errors.add(:name, "has already been taken")
      respond_to do |format|
        format.html do
          @players = Player.all
          flash.now[:alert] = @player.errors.full_messages.to_sentence
          render :index, status: :unprocessable_entity
        end
        format.json { render json: @player.errors, status: :unprocessable_entity }
      end
    end
  end

  def check_unique_name_for_update
    return unless params[:player] && params[:player][:name].present?
    if Player.where.not(id: params[:id]).exists?(name: params[:player][:name])
      @player = Player.find(params[:id]) unless defined?(@player) && @player
      @player.errors.add(:name, "has already been taken")
      respond_to do |format|
        format.html do
          flash.now[:alert] = @player.errors.full_messages.to_sentence
          render :edit, status: :unprocessable_entity
        end
        format.json { render json: @player.errors, status: :unprocessable_entity }
      end
    end
  end
  def player_params
    params.require(:player).permit(:name, :country, :gender)
  end
end