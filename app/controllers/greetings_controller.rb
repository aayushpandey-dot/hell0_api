class GreetingsController < ApplicationController
  def create
    name = params[:name]
    render json: { message: "Hi #{name}" }
  end
end
