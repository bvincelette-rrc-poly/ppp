require "test_helper"

class CartsControllerTest < ActionController::TestCase
  setup do
    # 创建一个产品用于测试
    @product = Product.create(name: "Test Product", price: 10.00, stock: 5)
    # 初始化购物车
    session[:cart] = { @product.id.to_s => 2 }
  end

  test "should complete checkout and reduce stock" do
    # 模拟 POST 请求到 checkout
    post :checkout
    # 检查重定向到首页
    assert_redirected_to root_path
    # 检查成功消息
    assert_equal "Checkout successful! Thank you for your purchase.", flash[:notice]
    # 检查库存减少
    @product.reload
    assert_equal 3, @product.stock
    # 检查购物车被清空
    assert_empty session[:cart]
  end
end