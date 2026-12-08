require "test_helper"

class MachinesControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get machines_url
    assert_response :success
  end

  test "should get show" do
    get machine_url(machines(:one))
    assert_response :success
    assert_select "turbo-frame#machine_details"
  end
end
