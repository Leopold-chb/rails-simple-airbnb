class FlatsController < ApplicationController
  before_action :set_flat, only: [:show, :edit, :update, :destroy]
  rescue_from ActiveRecord::RecordNotFound, with: :flat_not_found

  def index
    @flats = Flat.all
    if params[:search].present?
      @flats = @flats.where("name LIKE ? OR address LIKE ? OR description LIKE ?",
                           "%#{params[:search]}%",
                           "%#{params[:search]}%",
                           "%#{params[:search]}%")
    end
  end

  def show
  end

  def new
    @flat = Flat.new
  end

  def create
    @flat = Flat.new(flat_params)
    if @flat.save
      redirect_to @flat, notice: 'Appartement créé avec succès.'
    else
      render :new, status: :unprocessable_content
    end
  end

  def edit
  end

  def update
    if @flat.update(flat_params)
      redirect_to @flat, notice: 'Appartement mis à jour avec succès.'
    else
      render :edit, status: :unprocessable_content
    end
  end

  def destroy
    @flat.destroy
    redirect_to flats_path, notice: 'Appartement supprimé avec succès.'
  end

  private

  def set_flat
    @flat = Flat.find(params[:id])
  end

  def flat_not_found
    redirect_to flats_path, alert: "L'appartement demandé n'existe pas ou a été supprimé."
  end

  def flat_params
    params.require(:flat).permit(:name, :address, :description, :price_per_night, :number_of_guests, :picture_url)
  end
end
