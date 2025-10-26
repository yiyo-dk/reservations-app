class ReviewHostsController < ApplicationController
  before_action :require_user_login
  before_action :set_host

  def new
    @review_host = ReviewHost.new
  end

  def create
    @review_host = @host.review_hosts.build(review_host_params)
    @review_host.user = current_user

    if @review_host.save
      redirect_to root_path, notice: "Reseña al host creada con éxito."
    else
      flash.now[:alert] = "No se pudo crear la reseña."
      render :new, status: :unprocessable_entity
    end
  end

  private

  def set_host
    @host = Host.find(params[:host_id])
  end

  def require_user_login
    redirect_to new_session_path, alert: "Debes iniciar sesión" unless current_user
  end

  def review_host_params
    params.require(:review_host).permit(:title, :description, :rating)
  end
end
