class Admin::NewsletterSubscriptionsController < Admin::BaseController
  def index
    @subscriptions = NewsletterSubscription.order(created_at: :desc)
  end
end
