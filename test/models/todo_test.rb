require "test_helper"

class TodoTest < ActiveSupport::TestCase
  describe "validations" do
    it "is valid with a title" do
      todo = Todo.new(title: "Buy groceries")
      assert todo.valid?
    end

    it "is invalid without a title" do
      todo = Todo.new(title: nil)
      refute todo.valid?
      assert_includes todo.errors[:title], "can't be blank"
    end

    it "is invalid with a blank title" do
      todo = Todo.new(title: "")
      refute todo.valid?
    end
  end

  describe "defaults" do
    it "defaults completed to false" do
      todo = Todo.create!(title: "New todo")
      refute todo.completed
    end
  end
end
