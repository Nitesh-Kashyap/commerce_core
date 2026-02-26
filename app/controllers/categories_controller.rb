class CategoriesController < ApplicationController
  def index
    @categories = Category.order(:name)
  end

  def show
    @category = Category.find_by!(slug: params[:id])
    per_page = 6
    scoped_products = @category.products.order(created_at: :desc)

    @total_products = scoped_products.count
    @total_pages = [(@total_products.to_f / per_page).ceil, 1].max
    @page = params[:page].to_i
    @page = 1 if @page < 1
    @page = @total_pages if @page > @total_pages

    @products = scoped_products.offset((@page - 1) * per_page).limit(per_page)
  end
end
