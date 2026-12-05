# frozen_string_literal: true

class Counts
  include ActiveModel::Model

  attr_accessor :points, :comments

  def each
    %w[point comment].each do |k|
      v = send(k.pluralize.to_sym)
      yield(k, v) unless v.nil?
    end
  end
end
