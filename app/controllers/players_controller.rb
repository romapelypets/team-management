class PlayersController < ApplicationController
  before_action :set_team
  before_action :set_player, only: %i[ show edit update destroy ]

  # GET /teams/:team_id/players
  def index
    @players = @team.players
  end

  # GET /teams/:team_id/players/:id
  def show
  end

  # GET /teams/:team_id/players/new
  def new
    @player = @team.players.build
  end

  # GET /teams/:team_id/players/:id/edit
  def edit
  end

  # POST /teams/:team_id/players
  def create
    @player = @team.players.build(player_params)

    respond_to do |format|
      if @player.save
        format.html do
          if turbo_frame_request?
            redirect_to team_players_url(@team), notice: "Player was successfully created.", status: :see_other
          else
            redirect_to team_player_url(@team, @player), notice: "Player was successfully created."
          end
        end
        format.json { render :show, status: :created, location: team_player_url(@team, @player) }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @player.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /teams/:team_id/players/:id
  def update
    respond_to do |format|
      if @player.update(player_params)
        format.html do
          if turbo_frame_request?
            redirect_to team_players_url(@team), notice: "Player was successfully updated.", status: :see_other
          else
            redirect_to team_player_url(@team, @player), notice: "Player was successfully updated.", status: :see_other
          end
        end
        format.json { render :show, status: :ok, location: team_player_url(@team, @player) }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @player.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /teams/:team_id/players/:id
  def destroy
    @player.destroy!

    respond_to do |format|
      format.html do
        redirect_to team_players_url(@team), notice: "Player was successfully destroyed.", status: :see_other
      end
      format.json { head :no_content }
    end
  end

  private
    def set_team
      @team = Team.find(params.expect(:team_id))
    end

    def set_player
      @player = @team.players.find(params.expect(:id))
    end

    def player_params
      params.expect(player: %i[ name position ])
    end
end

