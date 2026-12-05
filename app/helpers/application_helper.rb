# frozen_string_literal: true

module ApplicationHelper
  def thumbnailer_present?
    ENV["REHOST_URL"].present?
  end
end
