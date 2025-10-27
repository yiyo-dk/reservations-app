class HistoriesController < ApplicationController

  def index
    @histories = current_user.histories.order(start_date: :desc)
  end
end

