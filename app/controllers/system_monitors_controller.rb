class SystemMonitorsController < ApplicationController
  before_action :set_system_monitor

  def show
    if @system_monitor.latest_trading_plan.present?
      @latest_trading_plan = CSV.parse(@system_monitor.latest_trading_plan, headers: true)
    else
      @latest_trading_plan = nil
    end
  end


  private

  def set_system_monitor
    @system_monitor = Current.user.system_monitor || Current.user.build_system_monitor
  end
end
