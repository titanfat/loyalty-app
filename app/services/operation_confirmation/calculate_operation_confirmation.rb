# frozen_string_literal: true

module OperationConfirmation
  class CalculateOperationConfirmation < BaseService
    def call(operation, write_off)
      original_check_summ = operation.check_summ.to_f
      cashback_percent = operation.cashback_percent.to_f
      amount_to_pay = original_check_summ - write_off

      {
        cashback: round(amount_to_pay * cashback_percent / 100.0),
        cashback_percent: cashback_percent,
        discount: operation.discount.to_f,
        discount_percent: operation.discount_percent.to_f,
        write_off: write_off,
        check_summ: round(amount_to_pay)
      }
    end

    private

    def round(value)
      value.round(2)
    end
  end
end
