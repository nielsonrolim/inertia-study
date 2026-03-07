require "test_helper"

class TodosControllerTest < ActionDispatch::IntegrationTest
  describe "#index" do
    it "renders the Todos inertia page" do
      get todos_path
      assert_response :success
    end
  end

  describe "#create" do
    it "creates a todo with valid params" do
      assert_difference "Todo.count", 1 do
        post todos_path, params: { todo: { title: "New todo" } }
      end
      assert_redirected_to todos_path
    end

    it "does not create a todo with blank title" do
      assert_no_difference "Todo.count" do
        post todos_path, params: { todo: { title: "" } }
      end
      assert_redirected_to todos_path
    end
  end

  describe "#update" do
    it "toggles completed status" do
      todo = Todo.create!(title: "Test todo")
      patch todo_path(todo), params: { todo: { completed: true } }
      assert_redirected_to todos_path
      assert todo.reload.completed
    end

    it "updates the title" do
      todo = Todo.create!(title: "Old title")
      patch todo_path(todo), params: { todo: { title: "New title" } }
      assert_equal "New title", todo.reload.title
    end
  end

  describe "#destroy" do
    it "deletes the todo" do
      todo = Todo.create!(title: "To delete")
      assert_difference "Todo.count", -1 do
        delete todo_path(todo)
      end
      assert_redirected_to todos_path
    end
  end
end
