class AddressesController < ApplicationController
  before_action :authenticate_user!

  def create
    @address = current_user.addresses.new(address_params)

    if @address.save
      redirect_to new_order_path, notice: "Address saved"
    else
      redirect_to new_order_path, alert: @address.errors.full_messages.to_sentence
    end
  end

  def update
    @address = current_user.addresses.find(params[:id])

    if @address.update(address_params)
      redirect_to new_order_path, notice: "Address updated"
    else
      redirect_to new_order_path, alert: @address.errors.full_messages.to_sentence
    end
  end

  private

  def address_params
    params.require(:address).permit(:line1, :city, :state, :pincode, :country)
  end
end
