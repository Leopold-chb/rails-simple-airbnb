class ReservationsController < ApplicationController
  before_action :set_flat
  before_action :set_reservation, only: [:show, :edit, :update, :destroy, :confirm, :cancel]
  rescue_from ActiveRecord::RecordNotFound, with: :record_not_found

  def index
    @reservations = @flat.reservations.order(start_date: :desc)
  end

  def show
  end

  def new
    @reservation = @flat.reservations.build
    @reservation.start_date = params[:start_date] if params[:start_date].present?
    @reservation.end_date = params[:end_date] if params[:end_date].present?
    @reservation.number_of_guests = params[:number_of_guests] if params[:number_of_guests].present?
  end

  def create
    @reservation = @flat.reservations.build(reservation_params)
    @reservation.status = 'confirmed' # Auto-confirm pour simplifier

    if @reservation.save
      redirect_to flat_path(@flat), notice: 'Réservation créée avec succès !'
    else
      render :new, status: :unprocessable_content
    end
  end

  def edit
  end

  def update
    if @reservation.update(reservation_params)
      redirect_to flat_reservation_path(@flat, @reservation), notice: 'Réservation mise à jour avec succès.'
    else
      render :edit, status: :unprocessable_content
    end
  end

  def destroy
    @reservation.destroy
    redirect_to flat_reservations_path(@flat), notice: 'Réservation supprimée avec succès.'
  end

  def confirm
    @reservation.update(status: 'confirmed')
    redirect_to flat_reservation_path(@flat, @reservation), notice: 'Réservation confirmée.'
  end

  def cancel
    @reservation.update(status: 'cancelled')
    redirect_to flat_reservation_path(@flat, @reservation), notice: 'Réservation annulée.'
  end

  private

  def set_flat
    @flat = Flat.find(params[:flat_id])
  end

  def set_reservation
    @reservation = @flat.reservations.find(params[:id])
  end

  def record_not_found
    if params[:flat_id] && !@flat
      redirect_to flats_path, alert: "L'appartement demandé n'existe pas ou a été supprimé."
    elsif @flat
      redirect_to flat_path(@flat), alert: "La réservation demandée n'existe pas ou a été supprimée."
    else
      redirect_to flats_path, alert: "La ressource demandée n'existe pas ou a été supprimée."
    end
  end

  def reservation_params
    params.require(:reservation).permit(:start_date, :end_date, :number_of_guests, :guest_name, :guest_email, :status)
  end
end
