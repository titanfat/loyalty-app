# frozen_string_literal: true

module OperationConfirmation
  class OperationConfirmationService < BaseService
    def call(params)
      user_params = params.fetch(:user)
      operation = find_operation(params[:operation_id], user_params[:id])
      write_off = normalize_write_off(params[:write_off])

      validate_write_off!(operation, user_params, write_off)

      calculation = CalculateOperationConfirmation.(operation, write_off)
      confirmed_operation = ConfirmOperation.confirm(operation, calculation)

      {
        status: 'ok',
        message: 'operation confirmed',
        operation: operation_info(confirmed_operation)
      }
    end

    private

    def find_operation(operation_id, user_id)
      OperationRepository.find_for_user(operation_id, user_id).tap do |operation|
        raise ArgumentError, 'operation not found' unless operation
        raise ArgumentError, 'operation already confirmed' if operation.done
      end
    end

    def normalize_write_off(write_off)
      write_off.to_f.round(2)
    end

    def validate_write_off!(operation, user_params, write_off)
      raise ArgumentError, 'write_off cannot be negative' if write_off.negative?
      raise ArgumentError, 'not enough bonuses' if write_off > user_params[:bonus].to_f
      raise ArgumentError, 'write_off exceeds allowed amount' if write_off > operation.allowed_write_off.to_f
      raise ArgumentError, 'write_off exceeds check summ' if write_off > operation.check_summ.to_f
    end

    def operation_info(operation)
      {
        user_id: operation.user_id,
        cashback: operation.cashback.to_f,
        cashback_percent: operation.cashback_percent.to_f,
        discount: operation.discount.to_f,
        discount_percent: operation.discount_percent.to_f,
        write_off: operation.write_off.to_f,
        check_summ: operation.check_summ.to_f
      }
    end
  end
end
