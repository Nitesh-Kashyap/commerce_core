class Admin::ProductsController < Admin::BaseController
  before_action :set_product, only: [:show, :edit, :update, :destroy]

  def index
    @products = Product.includes(:category).order(created_at: :desc)
  end

  def show; end

  def new
    @product = Product.new
  end

  def create
    @product = Product.new(product_params)

    if @product.save
      attach_uploaded_images(@product)
      redirect_to admin_product_path(@product), notice: "Product created"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit; end

  def update
    if @product.update(product_params)
      attach_uploaded_images(@product)
      redirect_to admin_product_path(@product), notice: "Product updated"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @product.destroy
    redirect_to admin_products_path, notice: "Product deleted"
  end

  private

  def set_product
    @product = Product.find_by!(slug: params[:id])
  end

  def product_params
    params.require(:product).permit(:title, :description, :price, :stock, :slug, :category_id)
  end

  def attach_uploaded_images(product)
    files = params.dig(:product, :images)
    return if files.blank?

    files.reject(&:blank?).each do |file|
      product.images.attach(file)
    end
  end
end
