Rails.application.routes.draw do
   namespace :api do
    namespace :v1 do
      resources :documents, only: [:create]

      
      post "chat", to: "chat#create"
    end
  end
   
end
