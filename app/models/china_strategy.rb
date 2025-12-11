class ChinaStrategy < ApplicationRecord
  belongs_to :user

  def self.create_from_api(req)
    snapshot_date = Time.at(req["update_time"])

    items = req["data"].map do |item|
      {
        name: item["策略名称"],
        theoretical_ratio: item["理论占比"],
        actual_ratio: item["实际占比"],
        position_ratio: item["策略仓位"],
        occupied_capital: item["占用资金"],
        daily_profit_loss: item["当日盈亏"],
        daily_return_rate: item["当日收益率"],
        snapshot_date: snapshot_date,
        user_id: Current.user.id
      }
    end

    ChinaStrategy.upsert_all(items, unique_by: [ :name, :snapshot_date, :user_id ])
  end

  def self.daily_items(user, days = 2)
    last_snapshots = user.china_strategies
      .select("DATE(snapshot_date) as date, MAX(snapshot_date) as last_snapshot, snapshot_date")
      .group("DATE(snapshot_date)")
      .order("last_snapshot DESC")
      .limit(days)

    last_snapshots.map do |snapshot|
      { date: snapshot.date, items: user.china_strategies.where(snapshot_date: snapshot.snapshot_date) }
    end
  end
end
