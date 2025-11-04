RSpec.describe UserImportForm do
  subject(:form) { described_class.new(csv_file:) }

  describe "#save" do
    context "with valid CSV" do
      let(:csv_file) { fixture_file_upload("valid_users.csv", "text/csv") }

      it "creates users for valid rows" do
        expect { form.save }.to change(User, :count).by(2)
      end

      it "returns true" do
        expect(form.save).to be true
      end

      it "populates results" do
        form.save

        expect(form.results).to be_a(Array)
        expect(form.results.size).to eq(3)
      end

      it "returns valid number of successful imports" do
        form.save
        expect(form.success_count).to eq(2)
      end

      it "returns valid number of failed imports" do
        form.save
        expect(form.failure_count).to eq(1)
      end
    end

    context "with invalid CSV" do
      let(:csv_file) { fixture_file_upload("invalid_users.csv", "text/csv") }

      it "does not create users for invalid rows" do
        expect { form.save }.not_to change(User, :count)
      end

      it "includes error messages in thr results object" do
        form.save

        first_failed_result = form.results.first
        second_failed_result = form.results[1]

        expect(first_failed_result.errors).to be_a(Array)
        expect(first_failed_result.errors).to include(/Name can't be blank/)
        expect(second_failed_result.errors).to include(/must contain at least one uppercase character/)
      end
    end

    context "having empty rows in the CSV file" do
      let(:csv_file) { fixture_file_upload("users_with_empty_rows.csv", "text/csv") }

      it "skips empty rows" do
        expect { form.save }.to change(User, :count).by(2)
      end
    end

    context "with no CSV file" do
      subject { described_class.new(csv_file: nil) }

      it "is invalid" do
        expect(subject).to be_invalid
      end

      it "returns false" do
        expect(subject.save).to be false
      end
    end

    context "with Malformed CSV" do
      let(:csv_file) { fixture_file_upload("malformed.csv", "text/csv") }

      it "is invalid" do
        expect(form).to be_invalid
      end

      it "returns false" do
        expect(form.save).to be false
      end

      it "has validation error for malformed CSV" do
        form.valid?
        expect(form.errors[:csv_file]).to include("is not readable or parseable")
      end
    end

    context "with Missing Headers" do
      let(:csv_file) { fixture_file_upload("wrong_headers.csv", "text/csv") }

      it "is invalid" do
        expect(form).to be_invalid
      end

      it "returns false" do
        expect(form.save).to be false
      end

      it "has validation error for headers" do
        form.valid?
        expect(form.errors[:csv_file]).to include("must have 'name' and 'password' headers")
      end
    end
  end
end
