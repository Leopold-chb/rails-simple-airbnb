class Reservation < ApplicationRecord
  belongs_to :flat

  validates :start_date, presence: true
  validates :end_date, presence: true
  validates :number_of_guests, presence: true, numericality: { greater_than: 0 }
  validates :guest_name, presence: true
  validates :guest_email, presence: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :status, presence: true, inclusion: { in: %w[pending confirmed cancelled] }

  validate :end_date_after_start_date
  validate :no_overlapping_reservations
  validate :guests_within_capacity

  before_validation :set_default_status, on: :create

  scope :confirmed, -> { where(status: 'confirmed') }
  scope :pending, -> { where(status: 'pending') }
  scope :cancelled, -> { where(status: 'cancelled') }
  scope :overlapping, ->(start_date, end_date) {
    where(
      "(start_date <= ? AND end_date >= ?)",
      end_date, start_date
    ).where.not(status: 'cancelled')
  }

  def duration
    (end_date - start_date).to_i
  end

  def total_price
    duration * flat.price_per_night
  end

  private

  def set_default_status
    self.status ||= 'pending'
  end

  def end_date_after_start_date
    return unless start_date && end_date

    errors.add(:end_date, "doit être après la date de début") if end_date <= start_date
  end

  def no_overlapping_reservations
    return unless start_date && end_date && flat

    overlapping = flat.reservations.overlapping(start_date, end_date)
    overlapping = overlapping.where.not(id: id) if persisted?

    errors.add(:base, "L'appartement n'est pas disponible pour ces dates") if overlapping.exists?
  end

  def guests_within_capacity
    return unless number_of_guests && flat

    errors.add(:number_of_guests, "ne peut pas dépasser la capacité de l'appartement (#{flat.number_of_guests} personnes)") if number_of_guests > flat.number_of_guests
  end
end
