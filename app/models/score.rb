class Score < ApplicationRecord
  belongs_to :team

  after_create_commit  -> { broadcast_prepend_to team, target: "scores" }
  after_update_commit  -> { broadcast_replace_to team }
  after_destroy_commit -> { broadcast_remove_to team }
end
