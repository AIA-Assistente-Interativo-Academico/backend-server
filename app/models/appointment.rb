class Appointment < ApplicationRecord
  belongs_to :user

  validates :title, presence: true
  validates :start_date, presence: true
  validates :start_time, presence: true
  validates :completed, inclusion: { in: [ true, false ] }
end
