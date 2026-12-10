# frozen_string_literal: true

class ExamResultsController < ApplicationController
  before_action :set_exam_result, only: [:update]
  authorize_resource

  def edit
    @exam = current_user.exams.find(params.expect(:id))
    @exam_result = if @exam.result(current_user).nil?
                     ExamResult.new(user: current_user, exam: @exam)
                   else
                     @exam.result(current_user)
                   end
  end

  def create
    attributes = params.expect(exam_result: %i[score exam_id])
    @exam = current_user.exams.find(attributes[:exam_id])
    @uni_module = @exam.uni_module
    @exam_result = @exam.exam_results.new(score: attributes[:score], user: current_user)

    if @exam_result.save
      redirect_to uni_module_exam_path(@uni_module, @exam), notice: 'Exam result was successfully created.'
    else
      redirect_to uni_module_exam_path(@uni_module, @exam), alert: 'Failed to create exam result.'
    end
  end

  def update
    if exam_result_params[:score].blank?
      @exam_result.destroy
      redirect_to uni_module_exam_path(@uni_module, @exam), notice: 'Exam result was removed.'
      return
    end

    if @exam_result.update(exam_result_params)
      redirect_to uni_module_exam_path(@uni_module, @exam), notice: 'Exam result was successfully updated.'
    else
      redirect_to uni_module_exam_path(@uni_module, @exam), alert: 'Failed to update exam result.'
    end
  end

  private

  # Use callbacks to share common setup or constraints between actions.
  def set_exam_result
    @exam_result = current_user.exam_results.find(params.expect(:id))
    @exam = current_user.exams.find(@exam_result.exam_id)
    @uni_module = @exam.uni_module
  end

  # Only allow a list of trusted parameters through.
  def exam_result_params
    params.expect(exam_result: [:score])
  end
end
