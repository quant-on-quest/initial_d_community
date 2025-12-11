# 判断A股交易日的模块
module ChinaStockTradingDay
  class << self
    # 判断指定日期是否是交易日
    # @param date [Date, Time, String] 要检查的日期
    # @return [Boolean] 是否是交易日
    def trading_day?(date = Date.today)
      date = parse_date(date)
      return false if date.nil?

      # 周末不是交易日
      return false if weekend?(date)

      # 节假日不是交易日
      return false if holiday?(date)

      true
    end

    # 判断指定日期是否是休市日
    # @param date [Date, Time, String] 要检查的日期
    # @return [Boolean] 是否是休市日
    def non_trading_day?(date = Date.today)
      !trading_day?(date)
    end

    # 获取下一个交易日
    # @param date [Date, Time, String] 起始日期
    # @return [Date] 下一个交易日
    def next_trading_day(date = Date.today)
      date = parse_date(date)
      return nil if date.nil?

      next_day = date + 1
      while non_trading_day?(next_day)
        next_day += 1
      end
      next_day
    end

    # 获取上一个交易日
    # @param date [Date, Time, String] 起始日期
    # @return [Date] 上一个交易日
    def previous_trading_day(date = Date.today)
      date = parse_date(date)
      return nil if date.nil?

      previous_day = date - 1
      while non_trading_day?(previous_day)
        previous_day -= 1
      end
      previous_day
    end

    # 获取指定年份的所有休市日期
    # @param year [Integer] 年份
    # @return [Array<Date>] 休市日期数组
    def holidays_for_year(year = Date.today.year)
      config = load_config
      return [] unless config.key?(year)

      year_config = config[year]
      holidays = []

      year_config.each_value do |dates|
        holidays.concat(dates)
      end

      holidays.sort
    end

    private

    # 解析日期
    def parse_date(date)
      case date
      when Date
        date
      when Time, DateTime
        date.to_date
      when String
        Date.parse(date)
      else
        nil
      end
    rescue ArgumentError
      nil
    end

    # 判断是否是周末
    def weekend?(date)
      # Saturday = 6, Sunday = 0
      date.saturday? || date.sunday?
    end

    # 判断是否是节假日
    def holiday?(date)
      config = load_config
      year = date.year

      return false unless config.key?(year)

      year_config = config[year]
      year_config.each_value do |dates|
        return true if dates.include?(date)
      end

      false
    end

    # 加载配置文件
    def load_config
      @config ||= begin
        config_path = File.join(Rails.root, "config", "china_stock_holidays.yml")
        YAML.load_file(config_path, permitted_classes: [Date, Symbol])
      end
    end

    # 重新加载配置（用于测试或配置更新）
    def reload_config!
      @config = nil
      load_config
    end
  end
end
