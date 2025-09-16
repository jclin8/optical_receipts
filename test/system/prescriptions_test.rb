require "application_system_test_case"

class PrescriptionsTest < ApplicationSystemTestCase
  setup do
    @prescription = prescriptions(:one)
  end

  test "visiting the index" do
    visit prescriptions_url
    assert_selector "h1", text: "Prescriptions"
  end

  test "should create prescription" do
    visit prescriptions_url
    click_on "New prescription"

    fill_in "Current rx", with: @prescription.current_rx
    fill_in "Customer", with: @prescription.customer_id
    fill_in "Dominant eye", with: @prescription.dominant_eye
    fill_in "Final cl rx", with: @prescription.final_cl_rx
    fill_in "Final rx", with: @prescription.final_rx
    fill_in "Pg no", with: @prescription.pg_no
    fill_in "Position of wear", with: @prescription.position_of_wear
    fill_in "Rx no", with: @prescription.rx_no
    fill_in "So no", with: @prescription.so_no
    fill_in "Subjective rx", with: @prescription.subjective_rx
    fill_in "Unaided va", with: @prescription.unaided_va
    click_on "Create Prescription"

    assert_text "Prescription was successfully created"
    click_on "Back"
  end

  test "should update Prescription" do
    visit prescription_url(@prescription)
    click_on "Edit this prescription", match: :first

    fill_in "Current rx", with: @prescription.current_rx
    fill_in "Customer", with: @prescription.customer_id
    fill_in "Dominant eye", with: @prescription.dominant_eye
    fill_in "Final cl rx", with: @prescription.final_cl_rx
    fill_in "Final rx", with: @prescription.final_rx
    fill_in "Pg no", with: @prescription.pg_no
    fill_in "Position of wear", with: @prescription.position_of_wear
    fill_in "Rx no", with: @prescription.rx_no
    fill_in "So no", with: @prescription.so_no
    fill_in "Subjective rx", with: @prescription.subjective_rx
    fill_in "Unaided va", with: @prescription.unaided_va
    click_on "Update Prescription"

    assert_text "Prescription was successfully updated"
    click_on "Back"
  end

  test "should destroy Prescription" do
    visit prescription_url(@prescription)
    click_on "Destroy this prescription", match: :first

    assert_text "Prescription was successfully destroyed"
  end
end
