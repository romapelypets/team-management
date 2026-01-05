class TeamsController < ApplicationController
  before_action :set_team, only: %i[ show edit update destroy start_score_simulator stop_score_simulator ]

  # GET /teams or /teams.json
  def index
    @teams = Team.all
  end

  # GET /teams/1 or /teams/1.json
  def show
  end

  def start_score_simulator
    Rails.cache.write("#{ScoreSimulatorJob::KEY_PREFIX}#{@team.id}", true, expires_in: 1.hour)
    ScoreSimulatorJob.perform_later(@team.id)
    redirect_to team_path(@team), notice: "Score simulator started (adds a new score every 15s).", status: :see_other
  end

  def stop_score_simulator
    Rails.cache.delete("#{ScoreSimulatorJob::KEY_PREFIX}#{@team.id}")
    redirect_to team_path(@team), notice: "Score simulator stopped.", status: :see_other
  end

  # GET /teams/new
  def new
    @team = Team.new
  end

  # GET /teams/1/edit
  def edit
  end

  # POST /teams or /teams.json
  def create
    @team = Team.new(team_params)

    respond_to do |format|
      if @team.save
        format.html do
          if turbo_frame_request?
            redirect_to teams_url, notice: "Team was successfully created.", status: :see_other
          else
            redirect_to @team, notice: "Team was successfully created."
          end
        end
        format.json { render :show, status: :created, location: @team }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @team.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /teams/1 or /teams/1.json
  def update
    respond_to do |format|
      if @team.update(team_params)
        format.html do
          if turbo_frame_request?
            redirect_to teams_url, notice: "Team was successfully updated.", status: :see_other
          else
            redirect_to @team, notice: "Team was successfully updated.", status: :see_other
          end
        end
        format.json { render :show, status: :ok, location: @team }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @team.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /teams/1 or /teams/1.json
  def destroy
    @team.destroy!

    respond_to do |format|
      format.html { redirect_to teams_path, notice: "Team was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_team
      @team = Team.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def team_params
      params.expect(team: [ :name, :city, :stadium ])
    end
end
