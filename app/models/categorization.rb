class Categorization < ApplicationRecord
  belongs_to :product
  belongs_to :category

  # 确保 product_id 和 category_id 不为空
  validates :product_id, presence: true
  validates :category_id, presence: true

  # 防止同一个产品和类别重复关联（可选）
  validates :product_id, uniqueness: { scope: :category_id, message: "already associated with this category" }
end