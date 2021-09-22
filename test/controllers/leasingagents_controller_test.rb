require "test_helper"

class LeasingagentsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @leasingagent = leasingagents(:one)
  end

  test "should get index" do
    get leasingagents_url
    assert_response :success
  end

  test "should get new" do
    get new_leasingagent_url
    assert_response :success
  end

  test "should create leasingagent" do
    assert_difference('Leasingagent.count') do
      post leasingagents_url, params: { leasingagent: { agent_id: @leasingagent.agent_id, email: @leasingagent.email, name: @leasingagent.name, password: @leasingagent.password, phone_number: @leasingagent.phone_number } }
    end

    assert_redirected_to leasingagent_url(Leasingagent.last)
  end

  test "should show leasingagent" do
    get leasingagent_url(@leasingagent)
    assert_response :success
  end

  test "should get edit" do
    get edit_leasingagent_url(@leasingagent)
    assert_response :success
  end

  test "should update leasingagent" do
    patch leasingagent_url(@leasingagent), params: { leasingagent: { agent_id: @leasingagent.agent_id, email: @leasingagent.email, name: @leasingagent.name, password: @leasingagent.password, phone_number: @leasingagent.phone_number } }
    assert_redirected_to leasingagent_url(@leasingagent)
  end

  test "should destroy leasingagent" do
    assert_difference('Leasingagent.count', -1) do
      delete leasingagent_url(@leasingagent)
    end

    assert_redirected_to leasingagents_url
  end
end
