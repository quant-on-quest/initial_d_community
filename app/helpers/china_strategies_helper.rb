module ChinaStrategiesHelper
  def get_all_strategies_daily_profit_loss(strategies)
    strategies.filter { |strategy| strategy.name != "非策略选股" }.sum(&:daily_profit_loss)
  end

  def get_all_strategies_daily_return_rate(strategies)
    strategies.filter { |strategy| strategy.name != "非策略选股" }.sum(&:daily_return_rate)
  end

  def get_update_time(daily_data)
    if daily_data.blank? or daily_data.first[:items].blank? or daily_data.first[:items].first.blank?
      return ""
    end
    if turbo_native_app?
      daily_data.first[:items].first.snapshot_date.strftime("%m月%d日 %H:%M")
    else
      daily_data.first[:items].first.snapshot_date.strftime("%Y-%m-%d %H:%M:%S")
    end
  end

  def change_daily_data_to_horizontal_bar(daily_data)
    red = "#fb2c36"
    green = "#00c951"

    colors = []
    data = {}

    all_daily_profit_loss = 0

    daily_data[0][:items].filter { |strategy| strategy.name != "非策略选股" }.each do |item|
      if item.daily_profit_loss > 0
        colors << red
      else
        colors << green
      end
      data[item.name] = item.daily_profit_loss
      all_daily_profit_loss += item.daily_profit_loss
    end

    data["全策略合计"] = all_daily_profit_loss

    if all_daily_profit_loss > 0
      colors << red
    else
      colors << green
    end

    bar_chart data, discrete: true, title: "今日表现 · #{all_daily_profit_loss}", colors: colors, suffix: "元"
  end


  def change_daily_data_to_chart(daily_data, title = "子策略收益率", suffix = "%")
    rt = {}

    daily_data.each do |daily|
      daily[:items].filter { |strategy| strategy.name != "非策略选股" }.each do |item|
        rt[item.name] ||= []
        rt[item.name] << { daily[:date] => item.daily_return_rate.to_f * 100 }
      end
    end

    rt = rt.map do |name, data|
      { name: name, data: data.reverse.reduce({}, :merge) }
    end

    if rt&.first&.dig(:data)&.size < 3
      bar_chart rt, discrete: true, title: title, suffix: suffix
    else
      line_chart rt, discrete: true, title: title, suffix: suffix
    end
  end

  # 子策略仓位
  def change_daily_data_to_chart_position(daily_data, title = "子策略仓位", suffix = "%", days = 5)
    rt = {}

    daily_data.each do |daily|
      daily[:items].filter { |strategy| strategy.name != "非策略选股" }.each do |item|
        rt[item.name] ||= []
        rt[item.name] << { daily[:date] => item.position_ratio.to_f * 100 }
      end
    end

    rt = rt.map do |name, data|
      { name: name, data: data.reverse.last(days).reduce({}, :merge) }
    end

    bar_chart rt, discrete: true, title: title, suffix: suffix
  end

  # 子策略占比，饼图，取最新的日期就好
  def change_daily_data_to_chart_actual_ratio(daily_data, title = "子策略占比", suffix = "%")
    rt = daily_data.last[:items].filter { |strategy| strategy.name != "非策略选股" }.reduce({}) do |acc, item|
      acc.merge(item.name => item.actual_ratio.to_f * 100)
    end

    pie_chart rt, discrete: true, title: title, suffix: suffix
  end
end
