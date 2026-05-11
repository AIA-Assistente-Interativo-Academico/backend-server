class AttendancesController < ApplicationController
  before_action :set_subject

  def index
    render json: @subject.attendances.order(:date)
  end

  def create
    attendance = @subject.attendances.new(attendance_params)
    if attendance.save
      render json: attendance, status: :created
    else
      render json: { errors: attendance.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    attendance = @subject.attendances.find(params[:id])
    if attendance.update(attendance_params)
      render json: attendance
    else
      render json: { errors: attendance.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    @subject.attendances.find(params[:id]).destroy
    render json: { message: "Registro removido com sucesso" }
  end

  private

  def set_subject
    @subject = current_user.subjects.find(params[:subject_id])
  end

  def attendance_params
    params.permit(:date, :present)
  end
end
