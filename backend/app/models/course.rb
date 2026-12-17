class Course < ApplicationRecord
  has_many :enrolments
  has_many :students, through: :enrolments
  validates :code, presence: true, uniqueness: true
end