# app/controllers/grades_controller.rb
class GradesController < ApplicationController
  def index
    subjects = current_user.subjects.includes(:attendances)

    render json: {
      summary:  summary_json(subjects),
      subjects: subjects.map { |s| subject_grade_json(s) }
    }, status: :ok
  end

  def show
    subject = find_subject(params[:subject_id])
    return unless subject

    render json: subject_grade_json(subject, detailed: true), status: :ok
  end


  def simulate
    result = run_simulation(simulate_params)

    if result[:error]
      render json: { error: result[:error] }, status: :unprocessable_entity
    else
      render json: { simulation: result }, status: :ok
    end
  end

  private

  def find_subject(id)
    current_user.subjects.find(id)
  rescue ActiveRecord::RecordNotFound
    render json: { error: "Disciplina não encontrada." }, status: :not_found
    nil
  end

  def simulate_params
    params.permit(:grade_1, :grade_2, :grade_3, :final_exam, :two_credit_subject)
  end


  def weighted_average(g1, g2, g3, two_credits)
    if two_credits
      ((g1 * 4) + (g2 * 5)).to_f / 9
    else
      ((g1 * 4) + (g2 * 5) + (g3 * 6)).to_f / 15
    end.round(2)
  end

  def final_average(mp, ef)
    ((mp + ef) / 2.0).round(2)
  end

  def minimum_to_pass(mp)
    [ (12.0 - mp).round(2), 0 ].max
  end

  def resolve_status(mp, mf = nil)
    if mp >= 7.0
      :approved
    elsif mp > 4.0
      mf.nil? ? :needs_final_exam : (mf >= 6.0 ? :approved_by_exam : :failed)
    else
      :failed
    end
  end

  STATUS_MESSAGES = {
    approved:         "Aprovado por média.",
    needs_final_exam: "Média entre 4,0 e 7,0. Necessário exame final.",
    approved_by_exam: "Aprovado pelo exame final.",
    failed:           "Reprovado.",
    pending:          "Aguardando notas.",
    partial:          "Notas parcialmente registradas."
  }.freeze


  def subject_grade_json(subject, detailed: false)
    # credits agora vem do model — automático via workload se não informado
    two_credits = subject.credits == 2
    g1, g2, g3  = subject.grade_1, subject.grade_2, subject.grade_3
    ef          = subject.final_exam

    can_calculate = two_credits ? (g1 && g2) : (g1 && g2 && g3)

    mp     = can_calculate ? weighted_average(g1, g2, g3, two_credits) : nil
    mf     = (mp && ef) ? final_average(mp, ef) : nil
    status = mp ? resolve_status(mp, mf) : grade_pending_status(g1, g2, g3, ef)

    base = {
      subject_id:         subject.id,
      subject_name:       subject.name,
      credits:            subject.credits,
      grade_status:       status,
      status_message:     STATUS_MESSAGES[status],
      weighted_average:   mp,
      final_average:      mf,
      minimum_final_exam: status == :needs_final_exam ? minimum_to_pass(mp) : nil,
      grades: {
        grade_1:    g1,
        grade_2:    g2,
        grade_3:    g3,
        final_exam: ef
      }
    }

    if detailed
      base[:attendance] = {
        total_classes: subject.total_classes,
        absences:      subject.absences,
        absence_limit: subject.absence_limit,
        status:        subject.attendance_status
      }
    end

    base
  end

  def summary_json(subjects)
    statuses = subjects.map do |s|
      two_credits = s.credits == 2
      g1, g2, g3  = s.grade_1, s.grade_2, s.grade_3
      ef          = s.final_exam
      can_calc    = two_credits ? (g1 && g2) : (g1 && g2 && g3)
      mp          = can_calc ? weighted_average(g1, g2, g3, two_credits) : nil
      mf          = (mp && ef) ? final_average(mp, ef) : nil
      mp ? resolve_status(mp, mf) : :pending
    end

    {
      total:            subjects.size,
      approved:         statuses.count { |s| s == :approved },
      approved_by_exam: statuses.count { |s| s == :approved_by_exam },
      needs_final_exam: statuses.count { |s| s == :needs_final_exam },
      failed:           statuses.count { |s| s == :failed },
      pending:          statuses.count { |s| %i[pending partial].include?(s) }
    }
  end

  def grade_pending_status(g1, g2, g3, ef)
    [ g1, g2, g3, ef ].any?(&:present?) ? :partial : :pending
  end

  def run_simulation(params)
    two_credits = params[:two_credit_subject].in?([ true, "true", "1" ])

    g1 = parse_grade(params[:grade_1])
    g2 = parse_grade(params[:grade_2])
    g3 = parse_grade(params[:grade_3])
    ef = parse_grade(params[:final_exam])

    return { error: "Por favor, insira um valor numérico válido entre 0 e 10." } unless grades_valid?(g1, g2, g3, ef, two_credits)

    mp     = weighted_average(g1, g2, g3 || 0, two_credits)
    mf     = ef ? final_average(mp, ef) : nil
    status = resolve_status(mp, mf)

    {
      weighted_average:   mp,
      final_average:      mf,
      grade_status:       status,
      status_message:     STATUS_MESSAGES[status],
      minimum_final_exam: status == :needs_final_exam ? minimum_to_pass(mp) : nil,
      grades: {
        grade_1:    g1,
        grade_2:    g2,
        grade_3:    g3,
        final_exam: ef
      }
    }
  end

  def parse_grade(value)
    return nil if value.blank?
    Float(value) rescue nil
  end

  def grades_valid?(g1, g2, g3, ef, two_credits)
    required = two_credits ? [ g1, g2 ] : [ g1, g2, g3 ]
    optional = [ ef ]

    required.all? { |g| g.present? && g.between?(0, 10) } &&
      optional.all? { |g| g.nil? || g.between?(0, 10) }
  end
end
