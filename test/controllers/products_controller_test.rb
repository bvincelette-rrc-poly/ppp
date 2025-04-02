require "test_helper"

class ProductsControllerTest < ActionController::TestCase
  setup do
    # 创建一个产品用于测试
    @product = Product.create(name: "Test Product", price: 10.00, stock: 5)
  end

  test "should add product to cart and redirect" do
    # 模拟 POST 请求到 add_to_cart
    post :add_to_cart, params: { id: @product.id }
    # 检查重定向到 carts_path
    assert_redirected_to carts_path
    # 检查成功消息
    assert_equal "#{@product.name} added to cart!", flash[:success]
    # 检查购物车中产品数量
    assert_equal 1, session[:cart][@product.id.to_s]
  end
end