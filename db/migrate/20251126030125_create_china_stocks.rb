class CreateChinaStocks < ActiveRecord::Migration[8.1]
  def change
    create_table :china_stocks do |t|
      t.string :strategy_name, null: false, comment: '策略名称'
      t.string :security_code, null: false, comment: '证券代码'
      t.string :security_name, null: false, comment: '证券名称'
      t.decimal :position_quantity, precision: 15, scale: 2, null: false, comment: '持仓量'
      t.decimal :position_ratio, precision: 10, scale: 10, null: false, comment: '占比'
      t.string :offset, null: false, comment: '偏移量'
      t.decimal :daily_profit_loss, precision: 15, scale: 2, comment: '当日盈亏'
      t.decimal :daily_return_rate, precision: 10, scale: 10, comment: '当日收益率'
      t.decimal :cumulative_profit_loss, precision: 15, scale: 2, comment: '累计盈亏'
      t.decimal :cumulative_return_rate, precision: 10, scale: 10, comment: '累计收益率'
      t.decimal :slippage, precision: 10, scale: 2, comment: '滑点（‰）'

      t.belongs_to :user, null: false, foreign_key: true
      t.datetime :snapshot_date, null: false, comment: '快照日期'

      t.timestamps
    end
    add_index :china_stocks, [ :strategy_name, :security_code, :offset, :snapshot_date, :user_id ], unique: true
  end
end
