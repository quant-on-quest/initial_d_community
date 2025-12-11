class Api::V1::SystemMonitorsController < Api::V1::ApplicationController
  before_action :set_system_monitor

  def rocket_heartbeat
    if @system_monitor.update(rocket_heartbeat: Time.now)
      render json: { status: "success" }
    else
      render json: { status: "error", message: "Failed to update rocket heartbeat" }, status: :server_error
    end
  end

  def qmt_proxy_heartbeat
    if @system_monitor.update(qmt_proxy_heartbeat: Time.now)
      render json: { status: "success" }
    else
      render json: { status: "error", message: "Failed to update qmt proxy heartbeat" }, status: :server_error
    end
  end

  def latest_trading_plan
    if @system_monitor.update(latest_trading_plan: params[:latest_trading_plan], trading_plan_updated_at: Time.now)
      @system_monitor.push_latest_trading_plan_to_user
      render json: { status: "success" }
    else
      render json: { status: "error", message: "Failed to update latest trading plan" }, status: :server_error
    end
  end

  def china_stock_position
    if @system_monitor.update(china_stock_position: params[:china_stock_position], china_stock_position_updated_at: Time.now)
      @system_monitor.push_china_stock_position_to_user
      render json: { status: "success" }
    else
      render json: { status: "error", message: "Failed to update china stock position" }, status: :server_error
    end
  end


  private

  def set_system_monitor
    @system_monitor = Current.user.system_monitor || Current.user.build_system_monitor
  end
end
