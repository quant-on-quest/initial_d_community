class Api::V1::ChinaStocksController < Api::V1::ApplicationController
  def create
    req = params.permit(:update_time, data: [ "策略名称", "证券代码", "证券名称", "持仓量", "占比", "offset", "当日盈亏", "当日收益率", "累计盈亏", "累计收益率", "滑点（‰）" ])
    result = ChinaStock.create_from_api(req)
    Current.user.broadcast_daily_china_stocks
    render json: { status: result }
  end
end
