class OperationRepository
  class << self
    def find_for_user(operation_id, user_id)
      Operation.where(id: operation_id, user_id: user_id).first
    end
  end
end
