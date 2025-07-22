require "test_helper"

class ContentsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @content = contents(:one)
  end

  test "should get index" do
    get contents_url, as: :json
    assert_response :success
  end

  test "should create content" do
    assert_difference("Content.count") do
      post contents_url, params: { content: { author: @content.author, body: @content.body, data: @content.data, id: @content.id, status: @content.status, title: @content.title } }, as: :json
    end

    assert_response :created
  end

  test "should show content" do
    get content_url(@content), as: :json
    assert_response :success
  end

  test "should update content" do
    patch content_url(@content), params: { content: { author: @content.author, body: @content.body, data: @content.data, id: @content.id, status: @content.status, title: @content.title } }, as: :json
    assert_response :success
  end

  test "should destroy content" do
    assert_difference("Content.count", -1) do
      delete content_url(@content), as: :json
    end

    assert_response :no_content
  end
end
