# frozen_string_literal: true

# A股交易日判断模块测试
#
# 该模块用于判断指定日期是否为A股交易日，支持以下功能：
#
# 基本使用示例：
#
#   # 1. 判断今天是否是交易日
#   ChinaStockTradingDay.trading_day?                      # => true/false (默认为今天)
#   ChinaStockTradingDay.trading_day?(Date.new(2025, 1, 1)) # => false (元旦休市)
#
#   # 2. 判断是否是休市日
#   ChinaStockTradingDay.non_trading_day?(Date.new(2025, 1, 1)) # => true
#
#   # 3. 获取下一个交易日
#   ChinaStockTradingDay.next_trading_day(Date.new(2025, 1, 1))     # => 2025-01-02
#   ChinaStockTradingDay.next_trading_day(Date.new(2025, 2, 4))     # => 2025-02-05 (跳过春节)
#
#   # 4. 获取上一个交易日
#   ChinaStockTradingDay.previous_trading_day(Date.new(2025, 1, 6)) # => 2025-01-03 (跳过周末)
#   ChinaStockTradingDay.previous_trading_day(Date.new(2025, 2, 5)) # => 2025-01-27 (跳过春节)
#
#   # 5. 获取指定年份的所有休市日期
#   ChinaStockTradingDay.holidays_for_year(2025) # => [Date, Date, ...]
#
#   # 6. 支持多种日期格式
#   ChinaStockTradingDay.trading_day?(Date.today)          # Date对象
#   ChinaStockTradingDay.trading_day?(Time.now)            # Time对象
#   ChinaStockTradingDay.trading_day?("2025-01-02")        # 字符串
#
# 配置文件：
#   休市日期配置在 config/china_stock_holidays.yml 文件中
#   可按年份维护，支持节假日和特殊周末休市日期

require "test_helper"
require "china_stock_trading_day"

class ChinaStockTradingDayTest < ActiveSupport::TestCase
  # Disable fixtures for this test class as we don't need database

  test "weekends are not trading days" do
    # 2025-01-04 is Saturday
    assert_not ChinaStockTradingDay.trading_day?(Date.new(2025, 1, 4))
    # 2025-01-05 is Sunday
    assert_not ChinaStockTradingDay.trading_day?(Date.new(2025, 1, 5))
  end

  test "weekdays that are not holidays are trading days" do
    # 2025-01-02 is Thursday, not a holiday
    assert ChinaStockTradingDay.trading_day?(Date.new(2025, 1, 2))
    # 2025-01-03 is Friday, not a holiday
    assert ChinaStockTradingDay.trading_day?(Date.new(2025, 1, 3))
  end

  test "new year holiday is not a trading day" do
    # 2025-01-01 is New Year
    assert_not ChinaStockTradingDay.trading_day?(Date.new(2025, 1, 1))
  end

  test "spring festival holidays are not trading days" do
    # 2025-01-28 to 2025-02-04 are Spring Festival holidays
    assert_not ChinaStockTradingDay.trading_day?(Date.new(2025, 1, 28))
    assert_not ChinaStockTradingDay.trading_day?(Date.new(2025, 2, 1))
    assert_not ChinaStockTradingDay.trading_day?(Date.new(2025, 2, 4))
    # 2025-02-05 is back to trading
    assert ChinaStockTradingDay.trading_day?(Date.new(2025, 2, 5))
  end

  test "qingming festival holidays are not trading days" do
    assert_not ChinaStockTradingDay.trading_day?(Date.new(2025, 4, 4))
    assert_not ChinaStockTradingDay.trading_day?(Date.new(2025, 4, 5))
    assert_not ChinaStockTradingDay.trading_day?(Date.new(2025, 4, 6))
  end

  test "labor day holidays are not trading days" do
    assert_not ChinaStockTradingDay.trading_day?(Date.new(2025, 5, 1))
    assert_not ChinaStockTradingDay.trading_day?(Date.new(2025, 5, 5))
  end

  test "dragon boat festival holidays are not trading days" do
    assert_not ChinaStockTradingDay.trading_day?(Date.new(2025, 5, 31))
    assert_not ChinaStockTradingDay.trading_day?(Date.new(2025, 6, 2))
  end

  test "national day and mid-autumn festival holidays are not trading days" do
    assert_not ChinaStockTradingDay.trading_day?(Date.new(2025, 10, 1))
    assert_not ChinaStockTradingDay.trading_day?(Date.new(2025, 10, 8))
  end

  test "special weekend closures are not trading days" do
    # 2025-01-26 is a special weekend closure (Sunday)
    assert_not ChinaStockTradingDay.trading_day?(Date.new(2025, 1, 26))
  end

  test "non_trading_day? is opposite of trading_day?" do
    trading_date = Date.new(2025, 1, 2)
    non_trading_date = Date.new(2025, 1, 1)

    assert_equal true, ChinaStockTradingDay.non_trading_day?(non_trading_date)
    assert_equal false, ChinaStockTradingDay.non_trading_day?(trading_date)
  end

  test "next_trading_day returns next trading day" do
    # From Friday 2025-01-03 to next trading day (skip weekend)
    assert_equal Date.new(2025, 1, 6), ChinaStockTradingDay.next_trading_day(Date.new(2025, 1, 3))

    # From holiday to next trading day (skip Spring Festival)
    assert_equal Date.new(2025, 2, 5), ChinaStockTradingDay.next_trading_day(Date.new(2025, 1, 27))
  end

  test "previous_trading_day returns previous trading day" do
    # From Monday 2025-01-06 to previous trading day (skip weekend)
    assert_equal Date.new(2025, 1, 3), ChinaStockTradingDay.previous_trading_day(Date.new(2025, 1, 6))

    # From day after Spring Festival to previous trading day (skip holiday)
    assert_equal Date.new(2025, 1, 27), ChinaStockTradingDay.previous_trading_day(Date.new(2025, 2, 5))
  end

  test "holidays_for_year returns all holidays for the year" do
    holidays = ChinaStockTradingDay.holidays_for_year(2025)

    assert holidays.is_a?(Array)
    assert_includes holidays, Date.new(2025, 1, 1)  # New Year
    assert_includes holidays, Date.new(2025, 2, 1)  # Spring Festival
    assert_includes holidays, Date.new(2025, 10, 1) # National Day
  end

  test "accepts different date formats" do
    date = Date.new(2025, 1, 2)

    # Date object
    assert ChinaStockTradingDay.trading_day?(date)

    # Time object
    assert ChinaStockTradingDay.trading_day?(date.to_time)

    # String
    assert ChinaStockTradingDay.trading_day?("2025-01-02")
  end
end
