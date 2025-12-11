module ChinaStocksHelper
  def xueqiu_link(security_code)
    code, market = security_code.split(".")
    xueqiu_code = "#{market.upcase}#{code}"

    link_to security_code, "https://xueqiu.com/S/#{xueqiu_code}", target: "_blank", class: "link link-secondary"
  end

  def format_rate(rate)
    value = number_to_percentage(rate.to_f * 100, precision: 2)
    if rate.to_f > 0
      color = "stock-up"
    else
      color = "stock-down"
    end

    content_tag :span, value, class: "text-#{color}"
  end

  def format_profit_loss(profit_loss)
    value = number_to_human(profit_loss.to_f, precision: 2)
    if profit_loss.to_f > 0
      color = "stock-up"
    else
      color = "stock-down"
    end
    content_tag :span, value, class: "text-#{color}"
  end
end
