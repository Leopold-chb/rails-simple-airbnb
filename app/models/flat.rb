class Flat < ApplicationRecord
  has_many :reservations, dependent: :destroy

  validates :name, presence: true

  def available?(start_date, end_date)
    reservations.overlapping(start_date, end_date).empty?
  end

  def upcoming_reservations
    reservations.confirmed.where("start_date >= ?", Date.today).order(:start_date)
  end
end
