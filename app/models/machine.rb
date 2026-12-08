class Machine < ApplicationRecord
  enum :status, {
    running: 0,
    down: 1,
    maintenance: 2
  }

  validates :name, presence: true
  validates :serial_number, presence: true, uniqueness: true
  validates :location, presence: true
end