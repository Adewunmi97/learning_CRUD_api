class Project < ApplicationRecord
  has_many :tasks, dependent: :destroy
  accepts_nested_attributes_for :tasks, allow_destroy: true
  
  validates :name, presence: true, length: { minimum: 3 }
  validates :description, presence: true
end