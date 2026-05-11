class Attendance < ApplicationRecord
  belongs_to :subject

  validates :date, presence: true
  validates :present, inclusion: { in: [ true, false ] }
end
