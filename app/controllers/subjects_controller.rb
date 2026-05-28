class SubjectsController < ApplicationController
    before_action :set_subject, only: [ :show, :update, :destroy ]

    def index
        subjects = current_user.subjects.map do |subject|
            subject_json(subject)
        end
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
    end

   def subject_params
    params.require(:subject).permit(
        :name,
        :workload,
        :credits,
        :grade_1,
        :grade_2,
        :grade_3,
        :final_exam
    )
    end

    def subject_json(subject)
    {
        id: subject.id,
        name: subject.name,
        workload: subject.workload,
        credits: subject.credits,

        grade_1: subject.grade_1,
        grade_2: subject.grade_2,
        grade_3: subject.grade_3,
        final_exam: subject.final_exam,

        weighted_average: subject.weighted_average,
        final_average: subject.final_average,
        grade_status: subject.grade_status,

        total_classes: subject.total_classes,
        absences: subject.absences,
        absence_limit: subject.absence_limit,
        attendance_status: subject.attendance_status
    }
end
end
