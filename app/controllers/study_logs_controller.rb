class StudyLogsController < ApplicationController
before_action :authenticate_user!

def index
@study_logs = current_user.study_logs

if params[:keyword].present?
  @study_logs = @study_logs.where(
    "title LIKE ?",
    "%#{params[:keyword]}%"
  )
end

@total_study_time =
  @study_logs.sum(:study_time)

@study_time_chart =
  @study_logs.group_by_day(:studied_on)
             .sum(:study_time)

end

def new
@study_log = StudyLog.new
end

def create
@study_log = current_user.study_logs.build(study_log_params)

if @study_log.save

  if params[:tag_names].present?

    params[:tag_names].split(",").each do |tag_name|

      tag = Tag.find_or_create_by(
        name: tag_name.strip
      )

      @study_log.tags << tag

    end

  end

  redirect_to study_logs_path

else
  render :new,
         status: :unprocessable_entity
end

end

def edit
@study_log = current_user.study_logs.find(params[:id])
end

def update
@study_log = current_user.study_logs.find(params[:id])

if @study_log.update(study_log_params)
  redirect_to study_logs_path
else
  render :edit,
         status: :unprocessable_entity
end

end

def destroy
@study_log = current_user.study_logs.find(params[:id])
@study_log.destroy

redirect_to study_logs_path

end

private

def study_log_params
params.require(:study_log).permit(
:title,
:content,
:study_time,
:studied_on
)
end
end
