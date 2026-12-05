# frozen_string_literal: true

module ApplicationHelper
  include Twitter::TwitterText::Autolink

  def thumbnailer_present?
    ENV["REHOST_URL"].present?
  end
end
