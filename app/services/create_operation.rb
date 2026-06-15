class CreateOperation
  def self.create(user, total)
    Operation.create(
      user_id: user.id,
      cashback: total[:cashback_amount],
      cashback_percent: total[:cashback_percent],
      discount: total[:discount_amount],
      discount_percent: total[:discount_percent],
      check_summ: total[:check_summ],
      allowed_write_off: total[:allowed_write_off],
      done: false
    )
  end
end
