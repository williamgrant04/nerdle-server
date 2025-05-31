Rails.application.routes.draw do
  post "/compare", to: "cards#compare"
  get "/date", to: "cards#date"
  get "/lost", to: "cards#lost"
end
