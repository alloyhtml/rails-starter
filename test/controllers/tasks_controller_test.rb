require "test_helper"

class TasksControllerTest < ActionDispatch::IntegrationTest
  test "the list shows the tasks and counts" do
    get root_path
    assert_response :success
    assert_includes response.body, "Open the menu on this row"
    assert_includes response.body, "2 open, 1 done"
  end

  test "add, mark done and delete" do
    post tasks_path, params: { title: "Buy milk" }
    assert_redirected_to root_path
    task = Task.find_by!(title: "Buy milk")

    patch toggle_task_path(task)
    assert task.reload.done

    delete task_path(task)
    assert_not Task.exists?(task.id)
  end

  test "an empty title adds nothing" do
    assert_no_difference("Task.count") { post tasks_path, params: { title: "  " } }
  end
end
