require "csv"

class UserImportForm
  include ActiveModel::Model
  include ActiveModel::Attributes

  attribute :csv_file

  validates :csv_file, presence: true, csv: true

  attr_reader :results

  def save
    return false unless valid?

    @results = process_csv_rows
    true
  end

  def success_count
    results.count(&:success?)
  end

  def failure_count
    results.count(&:failure?)
  end

  private

  def process_csv_rows
    results = []

    CSV.foreach(csv_file.path, headers: true).with_index(2) do |row, line_number|
      next if row_empty?(row)

      results << process_row(row, line_number)
    end

    results
  end

  def row_empty?(row)
    row.fields.all? { it.nil? || it.to_s.strip.empty? }
  end

  def process_row(row, line_number)
    user = User.new(name: row["name"], password: row["password"])

    if user.save
      Result.success(line_number, user.name, user.password)
    else
      Result.failure(line_number, row["name"], user.password, user.errors.full_messages)
    end
  rescue => e
    Result.failure(line_number, row["name"], user.password, [e.message])
  end

  class Result
    attr_reader :line_number, :name, :password, :errors

    def initialize(line_number:, name:, password:, errors: [], success: false)
      @line_number = line_number
      @name = name
      @password = password
      @errors = errors
      @success = success
    end

    def self.success(line_number, name, password)
      new(line_number:, name:, password:, success: true)
    end

    def self.failure(line_number, name, password, errors)
      new(line_number:, name:, password:, errors:, success: false)
    end

    def success?
      @success
    end

    def failure?
      !success?
    end
  end
end
