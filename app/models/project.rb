class Project < ApplicationRecord
  validates :name, presence: true, length: { minimum: 3 }
  validates :description, presence: true
end