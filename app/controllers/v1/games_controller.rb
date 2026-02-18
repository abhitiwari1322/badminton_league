class V1::GamesController < ApplicationController
  before_action :set_game, only: [:show, :edit, :update, :destroy]
  def index
    @games = Game.all
  end
  def show
  end
  def create
    @game = Game.new(game_params)
    if @game.save
      respond_to do |format|
        format.html { redirect_to v1_games_path, notice: "Match created successfully." }
        format.json { render json: @game, status: :ok }
      end
    else
      respond_to do |format|
        format.html do
          @games = Game.all
          flash.now[:alert] = @game.errors.full_messages.to_sentence
          render :index, status: :unprocessable_entity
        end
        format.json { render json: @game.errors, status: :unprocessable_entity }
      end
    end
  end

  def edit

  end

  def update
    if @game.update(game_params)
      respond_to do |format|
        format.html { redirect_to v1_game_path(@game), notice: "Match updated successfully." }
        format.json { render json: @game, status: :ok }
      end
    else
      respond_to do |format|
        format.html do
          flash.now[:alert] = @game.errors.full_messages.to_sentence
          render :edit, status: :unprocessable_entity
        end
        format.json { render json: @game.errors, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    if @game.destroy
      respond_to do |format|
        format.html { redirect_to v1_games_path, notice: "Match deleted successfully." }
        format.json { head :no_content }
      end
    else
      respond_to do |format|
        format.html do
          flash[:alert] = @game.errors.full_messages.to_sentence
          redirect_to v1_games_path
        end
        format.json { render json: @game.errors, status: :unprocessable_entity }
      end
    end
  end

  private
  def set_game
    @game = Game.find(params[:id])
  end

  def game_params
    gp = params.require(:game).permit(:player1_id, :player2_id, :event_date, :status, :player1_score, :player2_score, :winner_id)
    if gp[:event_date].present?
      begin
        gp[:event_date] = Time.zone.parse(gp[:event_date])
      rescue StandardError
        gp[:event_date] = nil
      end
    end
    gp
  end
end

