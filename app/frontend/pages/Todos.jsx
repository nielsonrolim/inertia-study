import { router, useForm, usePage } from "@inertiajs/react";

export default function Todos({ todos }) {
  const { errors } = usePage().props;
  const form = useForm({ title: "" });

  function handleSubmit(e) {
    e.preventDefault();
    form.post("/todos", { onSuccess: () => form.reset("title") });
  }

  function toggleCompleted(todo) {
    router.patch(`/todos/${todo.id}`, {
      todo: { completed: !todo.completed },
    });
  }

  function handleDelete(todo) {
    router.delete(`/todos/${todo.id}`);
  }

  return (
    <div className="max-w-xl mx-auto py-10 px-4">
      <h1 className="text-3xl font-bold text-gray-900 mb-6">Todo List</h1>

      <form onSubmit={handleSubmit} className="mb-6">
        <div className="flex gap-2">
          <input
            type="text"
            value={form.data.title}
            onChange={(e) => form.setData("title", e.target.value)}
            placeholder="Add a new todo..."
            className="flex-1 rounded-md border border-gray-300 px-3 py-2 text-sm shadow-sm focus:border-blue-500 focus:outline-none focus:ring-1 focus:ring-blue-500"
          />
          <button
            type="submit"
            disabled={form.processing}
            className="rounded-md bg-blue-600 px-4 py-2 text-sm font-medium text-white hover:bg-blue-700 disabled:opacity-50"
          >
            Add
          </button>
        </div>
        {errors?.title && (
          <p className="mt-1 text-sm text-red-600">{errors.title.join(", ")}</p>
        )}
      </form>

      <ul className="divide-y divide-gray-200">
        {todos.map((todo) => (
          <li key={todo.id} className="flex items-center gap-3 py-3">
            <input
              type="checkbox"
              checked={todo.completed}
              onChange={() => toggleCompleted(todo)}
              className="h-4 w-4 rounded border-gray-300 text-blue-600 focus:ring-blue-500"
            />
            <span
              className={`flex-1 text-sm ${
                todo.completed ? "line-through text-gray-400" : "text-gray-900"
              }`}
            >
              {todo.title}
            </span>
            <button
              type="button"
              onClick={() => handleDelete(todo)}
              className="text-sm text-red-500 hover:text-red-700"
            >
              Delete
            </button>
          </li>
        ))}
      </ul>
    </div>
  );
}
