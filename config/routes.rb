# frozen_string_literal: true

Rails.application.routes.draw do
  get "search", to: "search#index"
  get "search/autocomplete", to: "search#autocomplete"

  root "home#index"
end
