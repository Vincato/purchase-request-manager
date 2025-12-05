require "test_helper"

class PurchaseRequestsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @purchase_request = purchase_requests(:one)
  end

  test "should get index" do
    get purchase_requests_url
    assert_response :success
  end

  test "should get new" do
    get new_purchase_request_url
    assert_response :success
  end

  test "should create purchase_request" do
    assert_difference("PurchaseRequest.count") do
      post purchase_requests_url, params: { purchase_request: { amount: @purchase_request.amount, currency_id: @purchase_request.currency_id, department_id: @purchase_request.department_id, request_code: @purchase_request.request_code, requester_name: @purchase_request.requester_name, status: @purchase_request.status, title: @purchase_request.title } }
    end

    assert_redirected_to purchase_request_url(PurchaseRequest.last)
  end

  test "should show purchase_request" do
    get purchase_request_url(@purchase_request)
    assert_response :success
  end

  test "should get edit" do
    get edit_purchase_request_url(@purchase_request)
    assert_response :success
  end

  test "should update purchase_request" do
    patch purchase_request_url(@purchase_request), params: { purchase_request: { amount: @purchase_request.amount, currency_id: @purchase_request.currency_id, department_id: @purchase_request.department_id, request_code: @purchase_request.request_code, requester_name: @purchase_request.requester_name, status: @purchase_request.status, title: @purchase_request.title } }
    assert_redirected_to purchase_request_url(@purchase_request)
  end

  test "should destroy purchase_request" do
    assert_difference("PurchaseRequest.count", -1) do
      delete purchase_request_url(@purchase_request)
    end

    assert_redirected_to purchase_requests_url
  end
end
