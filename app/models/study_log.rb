class StudyLog < ApplicationRecord
  belongs_to :user

  has_many :study_log_tags, dependent: :destroy
  has_many :tags, through: :study_log_tags

  def start_time
    studied_on
  end
end
