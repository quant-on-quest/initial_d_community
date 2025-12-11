class Api::V1::ChinaStrategiesController < Api::V1::ApplicationController
  def create
    req = params.permit(:update_time, data: [ "策略名称", "理论占比", "实际占比", "策略仓位", "占用资金", "当日盈亏", "当日收益率" ])
    result = ChinaStrategy.create_from_api(req)
    Current.user.broadcast_daily_items
    render json: { status: result }
  end
end
