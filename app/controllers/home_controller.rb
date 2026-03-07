class HomeController < ApplicationController
  def index
    name = params[:name].presence || "World"
    render inertia: "Home", props: { name: name }
  end
end
