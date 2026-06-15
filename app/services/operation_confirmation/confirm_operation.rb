# frozen_string_literal: true

module OperationConfirmation
  class ConfirmOperation
    def self.confirm(operation, calculation)
      DB.transaction(isolation: :serializable) do
        operation.update(
          cashback: calculation[:cashback],
          write_off: calculation[:write_off],
          check_summ: calculation[:check_summ],
          done: true
        )
      end
    end
  end
end
