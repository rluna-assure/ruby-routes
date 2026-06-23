class AddDescriptionToBlogPost < ActiveRecord::Migration[8.1]
  def change
    add_column :blog_posts, :description, :string
  end
end
