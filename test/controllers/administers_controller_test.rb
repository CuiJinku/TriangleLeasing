require "test_helper"

class AdministersControllerTest < ActionDispatch::IntegrationTest
  setup do
    @administer = administers(:one)
  end

  test "should get index" do
    get administers_url
    assert_response :success
  end

  test "should get new" do
    get new_administer_url
    assert_response :success
  end

  test "should create administer" do
    assert_difference('Administer.count') do
      post administers_url, params: { administer: { admin_id: @administer.admin_id, email: @administer.email, name: @administer.name, password: @administer.password, phone_number: @administer.phone_number } }
    end

    assert_redirected_to administer_url(Administer.last)
  end

  test "should show administer" do
    get administer_url(@administer)
    assert_response :success
  end

  test "should get edit" do
    get edit_administer_url(@administer)
    assert_response :success
  end

  test "should update administer" do
    patch administer_url(@administer), params: { administer: { admin_id: @administer.admin_id, email: @administer.email, name: @administer.name, password: @administer.password, phone_number: @administer.phone_number } }
    assert_redirected_to administer_url(@administer)
  end

  test "should destroy administer" do
    assert_difference('Administer.count', -1) do
      delete administer_url(@administer)
    end

    assert_redirected_to administers_url
  end
end
