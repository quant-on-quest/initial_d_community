require "test_helper"

class ChinaStockPositionsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get china_stock_positions_index_url
    assert_response :success
  end
end
