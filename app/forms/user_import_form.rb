require "csv"

class UserImportForm
  include ActiveModel::Model
  include ActiveModel::Attributes

  attribute :csv_file

  validates :csv_file, presence: true, csv: true

  attr_reader :results

  def save
    return false unless valid?

    @results = []

    CSV.foreach(csv_file.path, headers: true).with_index(2) do |row, line_number|
      next if row_empty?(row)

      @results << process_row(row, line_number)
    end

    true
  end

  def success_count
    results.count(&:success?)
  end

  def failure_count
    results.count { |result| !result.success? }
  end

  private

  def row_empty?(row)
    row.fields.all?(&:nil?) || row.fields.all? { |field| field.to_s.strip.empty? }
  end

  def process_row(row, line_number)
    user = User.new(name: row["name"], password: row["password"])

    if user.save
      Result.success(line_number, user.name)
    else
      Result.failure(line_number, row["name"], user.errors.full_messages)
    end
  rescue => e
    Result.failure(line_number, row["name"], [e.message])
  end

  class Result
    attr_reader :line_number, :name, :errors

    def initialize(line_number:, name:, errors: [], success: false)
      @line_number = line_number
      @name = name
      @errors = errors
      @success = success
    end

    def self.success(line_number, name)
      new(line_number:, name:, success: true)
    end

    def self.failure(line_number, name, errors)
      new(line_number:, name:, errors:, success: false)
    end

    def success?
      @success
    end

    def failure?
      !success?
    end
  end
end
