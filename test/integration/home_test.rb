require "test_helper"

class HomeTest < ActionDispatch::IntegrationTest
  test "home and health respond" do
    get root_path
    assert_response :success
    assert_select "h1", "Shaadi"

    get rails_health_check_path
    assert_response :success
  end
end
