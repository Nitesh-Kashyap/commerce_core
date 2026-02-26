class SupportTicketsController < ApplicationController
  before_action :authenticate_user!, only: [:index, :show]
  before_action :set_support_ticket, only: [:show]
  before_action :prevent_admin_ticket_creation!, only: [:new, :create]

  def new
    @support_ticket = SupportTicket.new

    if user_signed_in?
      @support_ticket.name = current_user.email.split("@").first.titleize
      @support_ticket.email = current_user.email
    end
  end

  def create
    @support_ticket = SupportTicket.new(support_ticket_params)
    @support_ticket.user = current_user if user_signed_in?

    if @support_ticket.save
      redirect_to root_path, notice: "Support request submitted. We will contact you soon."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def index
    @support_tickets = current_user.support_tickets.order(created_at: :desc)
  end

  def show; end

  private

  def prevent_admin_ticket_creation!
    return unless current_user&.admin?

    redirect_to admin_support_tickets_path, alert: "Admins can only manage customer tickets"
  end

  def set_support_ticket
    @support_ticket = current_user.support_tickets.includes(support_ticket_updates: :user).find(params[:id])
  end

  def support_ticket_params
    params.require(:support_ticket).permit(:name, :email, :phone, :subject, :message)
  end
end
