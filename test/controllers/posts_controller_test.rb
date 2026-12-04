require "test_helper"

class PostsControllerTest < ActionDispatch::IntegrationTest
  test "visitors can view posts without seeing authors" do
    get posts_url

    assert_response :success
    assert_no_match "Written by:", response.body
  end

  test "visitors are redirected when trying to create a post" do
    get new_post_url

    assert_redirected_to new_user_session_url
  end

  test "visitors cannot submit posts" do
    assert_no_difference("Post.count") do
      post posts_url, params: {
        post: {
          title: "Test post",
          body: "Test content"
        }
      }
    end

    assert_redirected_to new_user_session_url
  end
end