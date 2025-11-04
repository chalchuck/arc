class CsvValidator < ActiveModel::EachValidator
  MAX_FILE_SIZE = 2.megabytes
  MAX_ROWS = 100
  REQUIRED_HEADERS = ["name", "password"].freeze

  def validate_each(record, attribute, value)
    return if value.blank?

    validate_file_type(record, attribute, value)
    validate_file_not_empty(record, attribute, value)
    validate_file_size(record, attribute, value)
    validate_file_readability(record, attribute, value)

    # this is here because I wanted to keep SRP by ensuring the validation handles everything works before starting to process the file
    return if record.errors[attribute].any?

    validate_headers(record, attribute, value)
    validate_row_count(record, attribute, value)
  end

  private

  def validate_file_type(record, attribute, value)
    unless value.content_type == "text/csv"
      record.errors.add(attribute, "must be a CSV file")
    end
  end

  def validate_file_not_empty(record, attribute, value)
    content = value.read
    value.rewind

    if content.strip.empty?
      record.errors.add(attribute, "must not be empty")
    end
  end

  def validate_file_size(record, attribute, value)
    if value.size > MAX_FILE_SIZE
      record.errors.add(attribute, "must be less than 2MB")
    end
  end

  def validate_file_readability(record, attribute, value)
    CSV.parse(value.read)
    value.rewind
  rescue CSV::MalformedCSVError, StandardError
    record.errors.add(attribute, "is not readable or parseable")
  end

  def validate_headers(record, attribute, value)
    csv = CSV.parse(value.read, headers: true)
    value.rewind

    if csv.headers.nil?
      record.errors.add(attribute, "must have headers")
      return
    end

    unless csv.headers == REQUIRED_HEADERS
      record.errors.add(attribute, "must have 'name' and 'password' headers")
    end
  end

  def validate_row_count(record, attribute, value)
    row_count = CSV.read(value.path, headers: true).length
    value.rewind

    if row_count > MAX_ROWS
      record.errors.add(attribute, "cannot contain more than #{MAX_ROWS} rows")
    end
  end
end

# ensure the file is a CSV file
# ensure the file is not empty
# double confirm that the file is within the expected size limit(2MB?) just for testing
# ensure the headers match the expected format(required headers (name,password))
# check to see if the file is readable/parseable (rescue CSV::MalformedCSVError, StandardError)
