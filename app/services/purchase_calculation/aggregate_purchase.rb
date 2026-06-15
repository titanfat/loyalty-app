module PurchaseCalculation
  class AggregatePurchase < BaseService
    def call(lines)
      total_amount = lines.sum { _1[:amount] }
      discount_amount = lines.sum { _1[:discount_amount] }
      check_summ = lines.sum { _1[:amount_after_discount] }
      cashback_amount = lines.sum { _1[:cashback_amount] }
      allowed_write_off = lines.select { _1[:loyalty_allowed] }.sum { _1[:amount_after_discount] }

      {
        total_amount: round(total_amount),
        check_summ: round(check_summ),
        discount_amount: round(discount_amount),
        discount_percent: percent(discount_amount, total_amount),
        cashback_amount: round(cashback_amount),
        cashback_percent: percent(cashback_amount, check_summ),
        allowed_write_off: round(allowed_write_off)
      }
    end

    private

    def percent(value, base)
      return 0.0 if base.to_f.zero?

      round(value.to_f * 100.0 / base.to_f)
    end

    def round(value)
      value.round(2)
    end
  end
end
