class ProductsController < ApplicationController
  def index
    @products = Product.all

    if params[:query].present? || params[:category_id].present?
      if params[:category_id].present?
        @category = Category.find_by(id: params[:category_id])
        if @category
          @products = @products.joins(:categories).where(categories: { id: @category.id })
        else
          @products = Product.none # No products if category is invalid
        end
      end

      if params[:query].present?
        query = params[:query].downcase
        @products = @products.where("LOWER(products.name) LIKE ? OR LOWER(products.description) LIKE ?", "%#{query}%", "%#{query}%")
      end
    end

    if params[:sort] == "price_asc"
      @products = @products.order(price: :asc)
    elsif params[:sort] == "price_desc"
      @products = @products.order(price: :desc)
    end

    # Debugging output
    Rails.logger.debug "Category ID: #{params[:category_id]}"
    Rails.logger.debug "Filtered Products SQL: #{@products.to_sql}"
    Rails.logger.debug "Filtered Products Count: #{@products.count}"
  end

  def show
    @product = Product.find(params[:id])
  end

  def add_to_cart
    @product = Product.find(params[:id])
    session[:cart] ||= {}
    session[:cart][@product.id.to_s] ||= 0
    session[:cart][@product.id.to_s] += 1
    flash[:success] = "#{@product.name} added to cart!"
    redirect_to carts_path
  end
end