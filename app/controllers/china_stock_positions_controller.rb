class ChinaStockPositionsController < ApplicationController
  before_action :set_system_monitor

  def index
    if @system_monitor.china_stock_position.present?
      @china_stock_positions = CSV.parse(@system_monitor.china_stock_position, headers: true)
    else
      @china_stock_positions = nil
    end
  end

  private

  def set_system_monitor
    @system_monitor = Current.user.system_monitor || Current.user.build_system_monitor
  end
end
