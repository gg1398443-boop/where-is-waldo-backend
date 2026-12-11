require "test_helper"

class CsrfControllerTest < ActionDispatch::IntegrationTest
  test "should get show" do
    get csrf_show_url
    assert_response :success
  end
end
