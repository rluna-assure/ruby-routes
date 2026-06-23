Rails.application.routes.draw do
  resources :blog_posts
  namespace :blog_posts do
    get "example"
  end

  namespace :welcome do
    get "index"
    get "about"
  end
  # get 'blog_posts/example'
  # get "welcome/index"
  # get "welcome/about"
  get "/about", to: redirect("/welcome/about")
  root "welcome#index"
end
