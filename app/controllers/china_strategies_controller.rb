class ChinaStrategiesController < ApplicationController
  def index
    # @china_strategies = Current.user.china_strategies.order(snapshot_date: :desc)

    @daily_items = ChinaStrategy.daily_items(Current.user, 30)
  end
end
