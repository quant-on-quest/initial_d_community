class Api::V1::ApplicationController < ActionController::API
  before_action :authenticate_with_api_key

  private

  def authenticate_with_api_key
    api_key = request.headers["Authorization"]&.remove("Bearer ")

    if api_key.blank?
      render json: { error: "Missing API key" }, status: :unauthorized
      return
    end

    @api_key = ApiKey.authenticate(api_key)

    if @api_key
      # 设置 Current.user，保持与现有系统兼容
      Current.session = @api_key
    else
      render json: { error: "Invalid API key" }, status: :unauthorized
    end
  end
end
