require "test_helper"

class PrescriptionsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @prescription = prescriptions(:one)
  end

  test "should get index" do
    get prescriptions_url
    assert_response :success
  end

  test "should get new" do
    get new_prescription_url
    assert_response :success
  end

  test "should create prescription" do
    assert_difference("Prescription.count") do
      post prescriptions_url, params: { prescription: { current_rx: @prescription.current_rx, customer_id: @prescription.customer_id, dominant_eye: @prescription.dominant_eye, final_cl_rx: @prescription.final_cl_rx, final_rx: @prescription.final_rx, pg_no: @prescription.pg_no, position_of_wear: @prescription.position_of_wear, rx_no: @prescription.rx_no, so_no: @prescription.so_no, subjective_rx: @prescription.subjective_rx, unaided_va: @prescription.unaided_va } }
    end

    assert_redirected_to prescription_url(Prescription.last)
  end

  test "should show prescription" do
    get prescription_url(@prescription)
    assert_response :success
  end

  test "should get edit" do
    get edit_prescription_url(@prescription)
    assert_response :success
  end

  test "should update prescription" do
    patch prescription_url(@prescription), params: { prescription: { current_rx: @prescription.current_rx, customer_id: @prescription.customer_id, dominant_eye: @prescription.dominant_eye, final_cl_rx: @prescription.final_cl_rx, final_rx: @prescription.final_rx, pg_no: @prescription.pg_no, position_of_wear: @prescription.position_of_wear, rx_no: @prescription.rx_no, so_no: @prescription.so_no, subjective_rx: @prescription.subjective_rx, unaided_va: @prescription.unaided_va } }
    assert_redirected_to prescription_url(@prescription)
  end

  test "should destroy prescription" do
    assert_difference("Prescription.count", -1) do
      delete prescription_url(@prescription)
    end

    assert_redirected_to prescriptions_url
  end
end
