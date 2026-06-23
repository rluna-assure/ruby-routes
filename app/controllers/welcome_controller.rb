class WelcomeController < ApplicationController
  def index
  end

  def about
    @blog_posts = BlogPost.all
  end
end
