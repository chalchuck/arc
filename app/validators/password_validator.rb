class PasswordValidator < ActiveModel::EachValidator
  COMPLEXITY_REGEX = /(?=.\d)(?=.[a-z])(?=.*[A-Z])/
  REPEATING_CHAR_REGEX = /(.)\1\1/

  def validate_each(record, attribute, value)
    @password = value
    @record = record
    @attribute = attribute
    # validate_length
    validate_characters
    validate_repeating_characters
  end

  def validate_length
    unless @password.length.between?(10, 16)
      @record.errors[@attribute] << "must be between 10 and 16 characters"
    end
  end

  def validate_characters
    unless /[a-z]/.match?(@password)
      @record.errors.add(@attribute, "must contain at least one lowercase character")
    end

    unless /[A-Z]/.match?(@password)
      @record.errors.add(@attribute, "must contain at least one uppercase character")
    end

    unless /\d/.match?(@password)
      @record.errors.add(@attribute, "must contain at least one digit")
    end
  end

  def validate_repeating_characters
    if @password.match?(REPEATING_CHAR_REGEX)
      @record.errors.add(@attribute, "cannot contain three repeating characters in a row")
    end
  end
end
