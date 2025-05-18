class Comment < ApplicationRecord
  has_rich_text :content

  belongs_to :post
  broadcasts_to :post
end
