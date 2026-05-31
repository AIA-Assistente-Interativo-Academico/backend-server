# app/controllers/subjects_controller.rb
class SubjectsController < ApplicationController
  before_action :set_subject, only: %i[show update destroy]

  def index
    subjects = current_user.subjects.includes(:attendances).map { |s| subject_json(s) }
    render json: subjects
  end

  def show
    render json: subject_json(@subject)
  end

  def create
    subject = current_user.subjects.new(subject_params)
    if subject.save
      render json: subject_json(subject), status: :created
    else
      render json: { errors: subject.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    if @subject.update(subject_params)
      render json: subject_json(@subject)
    else
      render json: { errors: @subject.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    @subject.destroy
    render json: { message: "Disciplina removida com sucesso" }
  end

  private

  def set_subject
    @subject = current_user.subjects.find(params[:id])
  rescue ActiveRecord::RecordNotFound
    render json: { error: "Disciplina não encontrada." }, status: :not_found
  end

  def subject_params
    params.permit(:name, :workload, :credits, :grade_1, :grade_2, :grade_3, :final_exam)
  end

  def subject_json(subject)
    {
      id:                subject.id,
      name:              subject.name,
      workload:          subject.workload,
      # credits: informado pelo usuário ou calculado automaticamente (1 crédito = 15h)
      credits:           subject.credits,
      total_classes:     subject.total_classes,
      absences:          subject.absences,
      absence_limit:     subject.absence_limit,
      attendance_status: subject.attendance_status,
      grades: {
        grade_1:    subject.grade_1,
        grade_2:    subject.grade_2,
        grade_3:    subject.grade_3,
        final_exam: subject.final_exam
      }
    }
  end
end
