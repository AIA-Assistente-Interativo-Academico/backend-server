class Subject < ApplicationRecord
  belongs_to :user
  has_many :attendances, dependent: :destroy

  # --- validações base ---
  validates :name,     presence: true
  validates :workload, presence: true, numericality: { greater_than: 0 }
  validates :credits,  numericality: { greater_than: 0, only_integer: true }, allow_nil: true

  validates :grade_1,    numericality: { greater_than_or_equal_to: 0, less_than_or_equal_to: 10 }, allow_nil: true
  validates :grade_2,    numericality: { greater_than_or_equal_to: 0, less_than_or_equal_to: 10 }, allow_nil: true
  validates :grade_3,    numericality: { greater_than_or_equal_to: 0, less_than_or_equal_to: 10 }, allow_nil: true
  validates :final_exam, numericality: { greater_than_or_equal_to: 0, less_than_or_equal_to: 10 }, allow_nil: true


  def absence_limit
    (workload * 0.25).floor
  end

  def total_classes
    attendances.count
  end

  def absences
    attendances.where(present: false).count
  end

  def attendance_status
    percentage = absences.to_f / absence_limit

    if absences > absence_limit
      :failed
    elsif percentage >= 0.75
      :warning
    else
      :safe
    end
  end

  def two_credit_subject?
    credits.present? && credits == 2
  end

  # Verifica se há notas suficientes para calcular a média
  def can_calculate_average?
    if two_credit_subject?
      grade_1.present? && grade_2.present?
    else
      grade_1.present? && grade_2.present? && grade_3.present?
    end
  end

  def weighted_average
    return nil unless can_calculate_average?

    if two_credit_subject?
      ((grade_1 * 4) + (grade_2 * 5)).to_f / 9
    else
      ((grade_1 * 4) + (grade_2 * 5) + (grade_3 * 6)).to_f / 15
    end.round(2)
  end

  # Média Final após exame: MF = (MP + EF) / 2
  def final_average
    return nil unless weighted_average.present? && final_exam.present?

    ((weighted_average + final_exam) / 2.0).round(2)
  end

  # Situação acadêmica completa
  def grade_status
    mp = weighted_average

    return :pending unless mp.present?

    if mp >= 7.0
      :approved          # aprovado direto
    elsif mp > 4.0
      mf = final_average
      if mf.nil?
        :needs_final_exam  # precisa fazer exame final
      elsif mf >= 6.0
        :approved_by_exam  # aprovado pelo exame
      else
        :failed            # reprovado mesmo no exame
      end
    else
      :failed              # MP ≤ 4.0, reprovado direto
    end
  end

  def self.simulate(params)
    g1         = params[:grade_1].to_f
    g2         = params[:grade_2].to_f
    g3         = params[:grade_3]
    ef         = params[:final_exam]
    is_two_credits = params[:two_credit_subject]

    if is_two_credits
      mp = ((g1 * 4) + (g2 * 5)).to_f / 9
    else
      return { error: "A3 é obrigatória para disciplinas com mais de 2 créditos." } if g3.blank?
      mp = ((g1 * 4) + (g2 * 5) + (g3.to_f * 6)).to_f / 15
    end

    mp = mp.round(2)

    result = { weighted_average: mp }

    if mp >= 7.0
      result[:grade_status] = :approved
    elsif mp > 4.0
      result[:grade_status] = :needs_final_exam
      result[:minimum_final_exam] = [(12.0 - mp).round(2), 0].max

      if ef.present?
        mf = ((mp + ef.to_f) / 2.0).round(2)
        result[:final_average] = mf
        result[:grade_status]  = mf >= 6.0 ? :approved_by_exam : :failed
      end
    else
      result[:grade_status] = :failed
    end

    result
  end
end