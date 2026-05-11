class Subject < ApplicationRecord
  belongs_to :user
  has_many :attendances, dependent: :destroy

  validates :name, presence: true
  validates :workload, presence: true, numericality: { greater_than: 0 }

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
end
