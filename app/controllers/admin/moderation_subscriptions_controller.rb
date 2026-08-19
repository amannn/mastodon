# frozen_string_literal: true

class Admin::ModerationSubscriptionsController < Admin::BaseController
  def index
    authorize :moderation_subscription, :index?

    @moderation_subscriptions = ModerationSubscription.order(priority: :asc)
  end
end
