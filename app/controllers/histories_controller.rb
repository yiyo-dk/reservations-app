class HistoriesController < ApplicationController

  def index
    @histories = current_user.histories.order(date: :desc)
  end
end

