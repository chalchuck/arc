class PasswordValidator < ActiveModel::EachValidator
  REPEATING_CHAR_REGEX = /(.)\1\1/

  def validate_each(record, attribute, value)
    return if value.blank?

    validate_character_requirements(record, attribute, value)
    validate_no_repeating_characters(record, attribute, value)
  end

  private

  def validate_character_requirements(record, attribute, password)
    unless password.match?(/[a-z]/)
      record.errors.add(attribute, "must contain at least one lowercase character")
    end

    unless password.match?(/[A-Z]/)
      record.errors.add(attribute, "must contain at least one uppercase character")
    end

    unless password.match?(/\d/)
      record.errors.add(attribute, "must contain at least one digit")
    end
  end

  def validate_no_repeating_characters(record, attribute, password)
    if password.match?(REPEATING_CHAR_REGEX)
      record.errors.add(attribute, "cannot contain three repeating characters in a row")
    end
  end
end
