class AddAuthorToBlogPost < ActiveRecord::Migration[8.1]
  def change
    add_column :blog_posts, :author, :string
  end
end
