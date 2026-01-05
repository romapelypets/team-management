class ScoreSimulatorJob < ApplicationJob
  queue_as :default

  KEY_PREFIX = "score_simulator:team:"

  def perform(team_id)
    team = Team.find_by(id: team_id)
    return unless team

    enabled = Rails.cache.read("#{KEY_PREFIX}#{team_id}")
    return unless enabled

    team.scores.create!(
      match_date: Date.current,
      points: rand(0..10)
    )

    self.class.set(wait: 15.seconds).perform_later(team_id)
  end
end

