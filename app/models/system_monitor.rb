class SystemMonitor < ApplicationRecord
  belongs_to :user

  include ActionView::RecordIdentifier

  after_update_commit do
    broadcast_replace_to user,
      partial: "system_monitors/system_monitor",
      locals: { system_monitor: self },
      target: dom_id(self, "status")
  end

  def push_latest_trading_plan_to_user
    latest_trading_plan = CSV.parse(self.latest_trading_plan, headers: true)
    broadcast_replace_to user,
      partial: "system_monitors/trading_plan",
      locals: { latest_trading_plan: latest_trading_plan, system_monitor: self },
      target: dom_id(self, "trading-plan")
  end

  def push_china_stock_position_to_user
    china_stock_positions = CSV.parse(self.china_stock_position, headers: true)
    broadcast_replace_to user,
      partial: "china_stock_positions/dashboard",
      locals: { china_stock_positions: china_stock_positions, system_monitor: self },
      target: "china-stock-positions-dashboard"
  end
end
