class ApiKey < ApplicationRecord
  belongs_to :user

  before_create :generate_token

  def generate_token
    self.token = SecureRandom.hex(32)
  end

  def self.authenticate(token)
    ApiKey.find_by(token: token)
  end
end
