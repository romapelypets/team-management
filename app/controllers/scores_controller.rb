class ScoresController < ApplicationController
  before_action :set_team
  before_action :set_score, only: %i[ show edit update destroy ]

  # GET /teams/:team_id/scores
  def index
    @scores = @team.scores.order(match_date: :desc, created_at: :desc)
  end

  # GET /teams/:team_id/scores/:id
  def show
  end

  # GET /teams/:team_id/scores/new
  def new
    @score = @team.scores.build(match_date: Date.current)
  end

  # GET /teams/:team_id/scores/:id/edit
  def edit
  end

  # POST /teams/:team_id/scores
  def create
    @score = @team.scores.build(score_params)

    respond_to do |format|
      if @score.save
        format.html do
          if turbo_frame_request?
            redirect_to team_path(@team), notice: "Score was successfully created.", status: :see_other
          else
            redirect_to team_score_url(@team, @score), notice: "Score was successfully created."
          end
        end
        format.json { render :show, status: :created, location: team_score_url(@team, @score) }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @score.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /teams/:team_id/scores/:id
  def update
    respond_to do |format|
      if @score.update(score_params)
        format.html do
          if turbo_frame_request?
            redirect_to team_path(@team), notice: "Score was successfully updated.", status: :see_other
          else
            redirect_to team_score_url(@team, @score), notice: "Score was successfully updated.", status: :see_other
          end
        end
        format.json { render :show, status: :ok, location: team_score_url(@team, @score) }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @score.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /teams/:team_id/scores/:id
  def destroy
    @score.destroy!

    respond_to do |format|
      format.html do
        redirect_to team_path(@team), notice: "Score was successfully destroyed.", status: :see_other
      end
      format.json { head :no_content }
    end
  end

  private
    def set_team
      @team = Team.find(params.expect(:team_id))
    end

    def set_score
      @score = @team.scores.find(params.expect(:id))
    end

    def score_params
      params.expect(score: %i[ match_date points ])
    end
end

