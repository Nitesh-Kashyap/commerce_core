class Admin::SupportTicketsController < Admin::BaseController
  before_action :set_support_ticket, only: [:show, :update_status]

  def index
    scope = SupportTicket.order(created_at: :desc)
    @filter = params[:filter].presence || "all"

    @support_tickets = case @filter
                       when "open"
                         scope.open
                       when "in_progress"
                         scope.in_progress
                       when "closed"
                         scope.closed
                       when "ongoing"
                         scope.where(status: [:open, :in_progress])
                       else
                         scope
                       end

    @open_count = SupportTicket.open.count
    @in_progress_count = SupportTicket.in_progress.count
    @closed_count = SupportTicket.closed.count
    @ongoing_count = SupportTicket.where(status: [:open, :in_progress]).count
    @all_count = SupportTicket.count
  end

  def show
    @updates = @support_ticket.support_ticket_updates.includes(:user).order(created_at: :desc)
  end

  def update_status
    comment = params[:comment].to_s.strip
    next_status = params[:status]

    if comment.blank?
      redirect_to admin_support_ticket_path(@support_ticket), alert: "Please add a comment while updating status"
      return
    end

    from_status = @support_ticket.status

    SupportTicket.transaction do
      @support_ticket.update!(status: next_status)
      @support_ticket.support_ticket_updates.create!(
        user: current_user,
        from_status: SupportTicket.statuses[from_status],
        to_status: SupportTicket.statuses[next_status],
        comment: comment
      )
    end

    redirect_to admin_support_ticket_path(@support_ticket), notice: "Support ticket updated"
  rescue ActiveRecord::RecordInvalid => e
    redirect_to admin_support_ticket_path(@support_ticket), alert: e.record.errors.full_messages.to_sentence
  end

  private

  def set_support_ticket
    @support_ticket = SupportTicket.find(params[:id])
  end
end
