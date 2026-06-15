# frozen_string_literal: true

module PurchaseCalculation
  class BuildPosition < BaseService
    def call(position, template)
      type_options(position, template)
    end

    private

    def type_options(position, template)
      product_rule = position[:product_rule]
      case product_rule&.fetch(:type, nil)
      when 'discount'
        {
          discount_percent: template.discount.to_f + product_rule[:value].to_f,
          cashback_percent: template.cashback.to_f,
          loyalty: true
        }
      when 'increased_cashback'
        {
          discount_percent: template.discount.to_f,
          cashback_percent: template.cashback.to_f + product_rule[:value].to_f,
          loyalty: true
        }
      when 'noloyalty'
        {
          discount_percent: 0,
          cashback_percent: 0,
          loyalty: false
        }
      else
        {
          discount_percent: template.discount.to_f,
          cashback_percent: template.cashback.to_f,
          loyalty: true
        }
      end
    end
  end
end
