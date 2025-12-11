class User < ApplicationRecord
  has_secure_password
  has_many :sessions, dependent: :destroy
  has_one :api_key, dependent: :destroy
  has_one :system_monitor, dependent: :destroy

  has_many :china_strategies, dependent: :destroy
  has_many :china_stocks, dependent: :destroy

  normalizes :email_address, with: ->(e) { e.strip.downcase }


  def name
    self[:name].presence || email_address.split("@").first
  end

  def generate_api_key
    self.api_key = ApiKey.create!(user: self)
  end

  def regenerate_api_key
    self.api_key.destroy
    generate_api_key
  end

  def get_api_key
    if self.api_key.blank?
      generate_api_key.token
    else
      self.api_key.token
    end
  end

  def broadcast_daily_items
    daily_items = ChinaStrategy.daily_items(self, 30)
    broadcast_replace_to self,
      partial: "china_strategies/dashboard",
      locals: { daily_items: daily_items },
      target: "china-strategies-dashboard"
  end

  def broadcast_daily_china_stocks
    china_stocks = self.china_stocks.daily
    broadcast_replace_to self,
      partial: "china_stocks/dashboard",
      locals: { china_stocks: china_stocks },
      target: "china-stocks-dashboard"
  end
end
