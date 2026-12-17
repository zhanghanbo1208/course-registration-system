class Student < ApplicationRecord
  has_many :enrolments
  has_many :courses, through: :enrolments
  validates :student_id, presence: true, uniqueness: true
end