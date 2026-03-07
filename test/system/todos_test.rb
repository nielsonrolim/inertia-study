require "application_system_test_case"

class TodosTest < ApplicationSystemTestCase
  test "visiting the todos page" do
    visit todos_path
    assert_selector "h1", text: "Todo List"
  end

  test "creating a todo" do
    visit todos_path
    fill_in "Add a new todo...", with: "Buy groceries"
    click_on "Add"
    assert_text "Buy groceries"
  end

  test "completing a todo" do
    Todo.create!(title: "Test todo")
    visit todos_path
    find("li", text: "Test todo").find("input[type='checkbox']").click
    assert_selector "span.line-through", text: "Test todo"
  end

  test "deleting a todo" do
    Todo.create!(title: "To be deleted")
    visit todos_path
    assert_text "To be deleted"
    click_on "Delete"
    assert_no_text "To be deleted"
  end

  test "showing validation error for blank title" do
    visit todos_path
    click_on "Add"
    assert_text "can't be blank"
  end
end
