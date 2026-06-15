# frozen_string_literal: true

module PurchaseCalculation
  class CalculatePositions < BaseService
    def call(position, template)
      rule = BuildPosition.(position, template)

      amount = position[:price].to_f * position[:quantity].to_f
      discount_amount = amount * rule[:discount_percent] / 100.0
      amount_after_discount = amount - discount_amount
      cashback_amount = amount_after_discount * rule[:cashback_percent] / 100.0
      product_rule = position[:product_rule]

      {
        id: position[:id],
        price: position[:price].to_f,
        quantity: position[:quantity].to_i,
        amount: round(amount),
        type: product_rule&.fetch(:type, nil),
        value: product_rule&.fetch(:value, nil),
        description: product_rule&.fetch(:name, nil),
        discount_percent: rule[:discount_percent],
        discount_amount: round(discount_amount),
        amount_after_discount: round(amount_after_discount),
        cashback_percent: rule[:cashback_percent],
        cashback_amount: round(cashback_amount),
        loyalty_allowed: rule[:loyalty]
      }
    end

    private

    def round(value)
      value.round(2)
    end
  end
end
