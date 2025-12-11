# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2025_11_28_030125) do
  create_table "api_keys", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "token"
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["user_id"], name: "index_api_keys_on_user_id"
  end

  create_table "china_stocks", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.decimal "cumulative_profit_loss", precision: 15, scale: 2
    t.decimal "cumulative_return_rate", precision: 10, scale: 10
    t.decimal "daily_profit_loss", precision: 15, scale: 2
    t.decimal "daily_return_rate", precision: 10, scale: 10
    t.string "offset", null: false
    t.decimal "position_quantity", precision: 15, scale: 2, null: false
    t.decimal "position_ratio", precision: 10, scale: 10, null: false
    t.string "security_code", null: false
    t.string "security_name", null: false
    t.decimal "slippage", precision: 10, scale: 2
    t.datetime "snapshot_date", null: false
    t.string "strategy_name", null: false
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["strategy_name", "security_code", "offset", "snapshot_date", "user_id"], name: "idx_on_strategy_name_security_code_offset_snapshot__81ea2859a0", unique: true
    t.index ["user_id"], name: "index_china_stocks_on_user_id"
  end

  create_table "china_strategies", force: :cascade do |t|
    t.decimal "actual_ratio"
    t.datetime "created_at", null: false
    t.decimal "daily_profit_loss"
    t.decimal "daily_return_rate"
    t.string "name"
    t.decimal "occupied_capital"
    t.decimal "position_ratio"
    t.datetime "snapshot_date"
    t.decimal "theoretical_ratio"
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["name", "snapshot_date", "user_id"], name: "index_china_strategies_on_name_and_snapshot_date_and_user_id", unique: true
    t.index ["user_id"], name: "index_china_strategies_on_user_id"
  end

  create_table "sessions", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "ip_address"
    t.datetime "updated_at", null: false
    t.string "user_agent"
    t.integer "user_id", null: false
    t.index ["user_id"], name: "index_sessions_on_user_id"
  end

  create_table "system_monitors", force: :cascade do |t|
    t.text "china_stock_position"
    t.datetime "china_stock_position_updated_at"
    t.datetime "created_at", null: false
    t.text "latest_trading_plan"
    t.datetime "qmt_proxy_heartbeat"
    t.datetime "rocket_heartbeat"
    t.datetime "trading_plan_updated_at"
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["user_id"], name: "index_system_monitors_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email_address", null: false
    t.string "password_digest", null: false
    t.datetime "updated_at", null: false
    t.index ["email_address"], name: "index_users_on_email_address", unique: true
  end

  add_foreign_key "api_keys", "users"
  add_foreign_key "china_stocks", "users"
  add_foreign_key "china_strategies", "users"
  add_foreign_key "sessions", "users"
  add_foreign_key "system_monitors", "users"
end
