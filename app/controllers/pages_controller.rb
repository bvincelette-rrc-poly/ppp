class PagesController < ApplicationController
  def home
    if session[:visited]
      redirect_to products_path
    else
      session[:visited] = true
    end
  end

  def about
    # 无需额外定义 @categories，已由 ApplicationController 处理
  end
end