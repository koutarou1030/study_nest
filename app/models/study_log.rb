class StudyLog < ApplicationRecord
  belongs_to :user

  def start_time
    studied_on
  end
end
