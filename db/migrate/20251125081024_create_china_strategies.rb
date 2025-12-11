class CreateChinaStrategies < ActiveRecord::Migration[8.1]
  def change
    create_table :china_strategies do |t|
      t.string :name
      t.decimal :theoretical_ratio
      t.decimal :actual_ratio
      t.decimal :position_ratio
      t.decimal :occupied_capital
      t.decimal :daily_profit_loss
      t.decimal :daily_return_rate
      t.datetime :snapshot_date

      t.belongs_to :user, null: false, foreign_key: true

      t.timestamps
    end
    add_index :china_strategies, [ :name, :snapshot_date, :user_id ], unique: true
  end
end
