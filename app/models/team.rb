class Team < ApplicationRecord
  has_many :players, dependent: :destroy
  has_many :scores, dependent: :destroy
end
