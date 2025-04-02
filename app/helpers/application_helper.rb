module ApplicationHelper
  # 格式化价格为美元，保留两位小数
  def format_price(price)
    number_to_currency(price, unit: "$", precision: 2)
  end
end