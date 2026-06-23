class AddTitleToBlogPost < ActiveRecord::Migration[8.1]
  def change
    add_column :blog_posts, :title, :string
  end
end
