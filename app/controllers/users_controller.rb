class UsersController < ApplicationController
  def show
  end

  def regenerate_api_key
    Current.user.regenerate_api_key
    redirect_to user_path, notice: "API Key has been regenerated."
  end
end
