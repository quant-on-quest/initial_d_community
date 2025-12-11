class AddChinaStockPositionToSystemMonitors < ActiveRecord::Migration[8.1]
  def change
    add_column :system_monitors, :china_stock_position, :text
    add_column :system_monitors, :china_stock_position_updated_at, :datetime
  end
end
