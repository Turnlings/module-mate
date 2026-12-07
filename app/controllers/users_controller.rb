# frozen_string_literal: true

class UsersController < ApplicationController
  before_action :set_user, only: %i[show edit_target update_target edit_active_days update_active_days]
  authorize_resource

  # GET /users/1 or /users/1.json
  def show
    @exam_data = exam_data

    @exam_type_data = Exam.joins(:uni_module)
                          .where(uni_module: current_user.uni_modules)
                          .group(:type)
                          .sum('exams.weight * uni_modules.credits / 100')

    start_date = 180.days.ago.to_date
    start_date += (1 - start_date.wday) % 7 # Move to next Monday
    end_date   = Time.zone.today

    normalized_logs = normalize_logs(start_date)

    # Get exams grouped by their due dates
    exams_by_date = current_user.exams
                                .where(due: start_date.beginning_of_day..end_date.end_of_day)
                                .group_by { |exam| exam.due.to_date.to_s }

    # Fill missing days with 0 and include exam names
    @contributions = (start_date..end_date).map do |date|
      {
        date: date.to_s,
        value: normalized_logs[date.to_s] || 0,
        exams: exams_by_date[date.to_s]&.map { |exam| "#{exam.uni_module.code}: #{exam.name}" } || []
      }
    end
  end

  def edit_target; end

  def update_target
    if @user.update(target_params)
      redirect_to user_path(@user), notice: 'Target grade was successfully updated.'
    else
      render :edit_target, status: :unprocessable_content
    end
  end

  def edit_active_days; end

  def update_active_days
    days = params[:active_days] || []
    bitmask = days.map(&:to_i).sum

    if @user.update(active_days: bitmask)
      redirect_to user_path(@user), notice: 'Active days were successfully updated.'
    else
      render :edit_active_days, status: :unprocessable_content
    end
  end

  private

  # Use callbacks to share common setup or constraints between actions.
  def set_user
    @user = User.find(params.expect(:id))
  end

  # Only allow a list of trusted parameters through.
  def user_params
    params.expect(user: [:email])
  end

  def exam_data
    @user.exam_results
         .includes(:exam)
         .select { |res| res.exam&.due.present? && res.score.present? }
         .map do |res|
      {
        name: res.exam.name,
        data: [[res.exam.due.to_date, res.score.to_f]]
      }
    end
  end

  def normalize_logs(start_date)
    # Get summed minutes per day as strings
    raw_logs = current_user.timelogs
                           .where(date: start_date.beginning_of_day..)
                           .group(:date)
                           .sum(:minutes)

    # Normalize keys to string YYYY-MM-DD
    raw_logs.transform_keys { |k| k.to_date.to_s }
  end

  def target_params
    params.expect(user: [:target])
  end

  def active_days_params
    params.permit(active_days: [])
  end
end
