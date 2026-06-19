class Tag < ApplicationRecord
  has_many :study_log_tags, dependent: :destroy
  has_many :study_logs, through: :study_log_tags

  validates :name, presence: true
end
