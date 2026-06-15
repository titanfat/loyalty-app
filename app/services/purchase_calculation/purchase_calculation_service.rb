# frozen_string_literal: true

module PurchaseCalculation
  class PurchaseCalculationService < BaseService
    def call(params)
      user = UserRepository.find_with_template(params[:user_id])
      raise ArgumentError, 'user not found' unless user

      positions = define_positions(params[:positions] || [])
      raise ArgumentError, 'positions empty' if positions.empty?

      lines = positions.map { CalculatePositions.(_1, user.template) }
      total = AggregatePurchase.(lines)
      operation = create_operation(user, total)

      {
        status: 'ok',
        user_info: user_info(user),
        operation_id: operation.id,
        check_summ: total[:check_summ],
        bonuses: bonuses_info(user, total),
        discount: discount_info(total),
        positions: lines
      }
    end

    private

    def define_positions(positions)
      product_rules = product_rules_by_id(positions.map { _1[:id] })

      positions.map do |position|
        position.merge(product_rule: product_rules[position[:id]])
      end
    end

    def product_rules_by_id(ids)
      ProductRepository.products_by_ids(ids).all.each_with_object({}) do |product, hash|
        hash[product.id] = product.values
      end
    end

    def create_operation(user, total)
      CreateOperation.create(user, total)
    end

    def user_info(user)
      {
        id: user.id,
        template_id: user.template_id,
        name: user.name,
        bonus: user.bonus.to_f
      }
    end

    def bonuses_info(user, total)
      {
        balance: user.bonus.to_f,
        allowed_write_off: total[:allowed_write_off],
        cashback_percent: total[:cashback_percent],
        cashback: total[:cashback_amount]
      }
    end

    def discount_info(total)
      {
        discount: total[:discount_amount],
        discount_percent: total[:discount_percent]
      }
    end
  end
end
