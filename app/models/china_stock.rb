class ChinaStock < ApplicationRecord
  belongs_to :user

  scope :daily, -> {
    where(snapshot_date: maximum(:snapshot_date)).order(:strategy_name)
  }


  def self.create_from_api(req)
    snapshot_date = Time.at(req["update_time"])

    items = req["data"].map do |json_data|
      {
        strategy_name: json_data["策略名称"],
        security_code: json_data["证券代码"],
        security_name: json_data["证券名称"],
        position_quantity: json_data["持仓量"],
        position_ratio: json_data["占比"],
        offset: json_data["offset"],
        daily_profit_loss: json_data["当日盈亏"],
        daily_return_rate: json_data["当日收益率"],
        cumulative_profit_loss: json_data["累计盈亏"],
        cumulative_return_rate: json_data["累计收益率"],
        slippage: json_data["滑点（‰）"] == "None" ? nil : json_data["滑点（‰）"].to_f,
        snapshot_date: snapshot_date,
        user_id: Current.user.id
      }
    end

    ChinaStock.upsert_all(items, unique_by: [ :strategy_name, :security_code, :offset, :snapshot_date, :user_id ])
  end
end
