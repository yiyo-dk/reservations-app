class ReviewsController < ApplicationController
  before_action :set_reservation
  
  def new
    @review = @reservation.reviews.build
  end
  def create
    @review = @reservation.reviews.build(review_params)
    @review.user = current_user

    if @review.save
      redirect_to root_path, alert: "Review creada con éxito."
    else
      redirect_to root_path, alert: "No se pudo crear la review."
    end
  end

  private

  def set_reservation
    @reservation = Reservation.find(params[:reservation_id])
  end

  def review_params
    params.require(:review).permit(:title, :description, :rating)
  end
end
