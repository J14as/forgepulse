require "application_system_test_case"

class MachinesTest < ApplicationSystemTestCase
  test "selecting a machine loads its details in the dashboard" do
    machine = machines(:one)

    visit root_url
    click_on machine.name

    assert_selector "turbo-frame#machine_details", text: machine.serial_number
  end
end
