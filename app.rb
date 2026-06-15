# frozen_string_literal: true

require 'json'
require 'sinatra'
require 'byebug'
require_relative 'config/boot'

class LoyaltyOperations < Sinatra::Base
  before do
    content_type :json
  end

  get '/' do
    { status: 'ok' }.to_json
  end

  post '/operation' do
    result = PurchaseCalculation::PurchaseCalculationService.(json_params)

    status 201
    result.to_json
  rescue NotImplementedError => e
    not_implemented_response(e.message)
  end

  post '/submit' do
    result = OperationConfirmation::OperationConfirmationService.(json_params)

    status 200
    result.to_json
  rescue NotImplementedError => e
    not_implemented_response(e.message)
  end

  private

  def json_params
    JSON.parse(request.body.read, symbolize_names: true)
  end

  def not_implemented_response(message)
    status 501
    { error: message }.to_json
  end
end
