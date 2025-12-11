class ChinaStocksController < ApplicationController
  def index
    @china_stocks = Current.user.china_stocks.daily
  end
end
