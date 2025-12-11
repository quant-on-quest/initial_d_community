class CreateSystemMonitors < ActiveRecord::Migration[8.1]
  def change
    create_table :system_monitors do |t|
      t.datetime :rocket_heartbeat
      t.datetime :qmt_proxy_heartbeat
      t.text :latest_trading_plan
      t.datetime :trading_plan_updated_at

      t.belongs_to :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
