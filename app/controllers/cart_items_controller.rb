class CartItemsController < ApplicationController
  def create
    product = Product.find(params[:product_id])
    quantity = sanitized_quantity

    cart_item = current_cart.cart_items.find_or_initialize_by(product: product)
    cart_item.quantity = cart_item.quantity.to_i + quantity

    if cart_item.save
      redirect_to cart_path, notice: "Item added to cart"
    else
      redirect_back fallback_location: products_path, alert: cart_item.errors.full_messages.to_sentence
    end
  end

  def update
    cart_item = current_cart.cart_items.find(params[:id])

    if cart_item.update(quantity: sanitized_quantity)
      redirect_to cart_path, notice: "Cart updated"
    else
      redirect_to cart_path, alert: cart_item.errors.full_messages.to_sentence
    end
  end

  def destroy
    cart_item = current_cart.cart_items.find(params[:id])
    cart_item.destroy

    redirect_to cart_path, notice: "Item removed from cart"
  end

  private

  def sanitized_quantity
    [params.fetch(:quantity, 1).to_i, 1].max
  end
end
