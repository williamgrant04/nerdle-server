Rails.application.routes.draw do
  post "/compare", to: "cards#compare"
end
