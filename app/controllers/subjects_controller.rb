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
        params.permit(:name, :workload)
    end

    def subject_json(subject)
        {
            id: subject.id,
            name: subject.name,
            workload: subject.workload,
            total_classes: subject.total_classes,
            absences: subject.absences,
            absence_limit: subject.absence_limit,
            status: subject.attendance_status
        }
    end
end
