class TodosController < ApplicationController
  def index
    render inertia: "Todos", props: { todos: Todo.order(created_at: :desc) }
  end

  def create
    todo = Todo.new(todo_params)
    if todo.save
      redirect_to todos_path
    else
      redirect_to todos_path, inertia: { errors: todo.errors }
    end
  end

  def update
    todo = Todo.find(params[:id])
    todo.update!(todo_params)
    redirect_to todos_path
  end

  def destroy
    Todo.find(params[:id]).destroy!
    redirect_to todos_path
  end

  private

  def todo_params
    params.require(:todo).permit(:title, :completed)
  end
end
