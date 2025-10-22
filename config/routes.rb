Rails.application.routes.draw do
  post "/greet", to: "greetings#create"
end
