RSpec.describe User do
  subject { User.new(name:, password:) }

  let(:name) { "Tony Stark" }
  let(:password) { "@ArcReact0r!" }

  describe "validations" do
    it { should validate_presence_of(:name) }
    it { should validate_length_of(:name).is_at_most(50) }
    it { should validate_presence_of(:password) }
    it {
      should validate_length_of(:password)
        .is_at_least(10).is_at_most(16)
        .with_message("must be between 10 and 16 characters")
    }
  end

  context "with valid attributes" do
    it { is_expected.to be_valid }
  end

  context "when the name is blank" do
    let(:name) { "" }

    it { is_expected.not_to be_valid }

    it "has error message on name" do
      subject.valid?
      expect(subject.errors[:name]).to include("can't be blank")
    end
  end

  describe "strong passwords" do
    context "with password 'Aqpfk1swods'" do
      let(:password) { "Aqpfk1swods" }
      it { is_expected.to be_valid }
    end

    context "with password 'QPFJWz1343439'" do
      let(:password) { "QPFJWz1343439" }
      it { is_expected.to be_valid }
    end

    context "with password 'PFSHH78KSMa'" do
      let(:password) { "PFSHH78KSMa" }
      it { is_expected.to be_valid }
    end
  end

  describe "invalid passwords" do
    context "with password 'Abc123' (too short)" do
      let(:password) { "Abc123" }
      it { is_expected.not_to be_valid }

      it "has correct error message" do
        subject.valid?
        expect(subject.errors[:password]).to include("must be between 10 and 16 characters")
      end
    end

    context "with password 'abcdefghijklmnop' (no uppercase or digit)" do
      let(:password) { "abcdefghijklmnop" }
      it { is_expected.not_to be_valid }

      it "has correct error messages" do
        subject.valid?

        expect(subject.errors[:password]).to include("must contain at least one uppercase character")
        expect(subject.errors[:password]).to include("must contain at least one digit")
      end
    end

    context "with password 'AAAfk1swods' (three repeating characters)" do
      let(:password) { "AAAfk1swods" }
      it { is_expected.not_to be_valid }

      it "has correct error message" do
        subject.valid?
        expect(subject.errors[:password]).to include("cannot contain three repeating characters in a row")
      end
    end

    context "with password longer than 16 chars" do
      let(:password) { "@AAAfk1swodsAAAfk1swodsAAAfk1swods" }
      it { is_expected.not_to be_valid }

      it "has correct error message" do
        subject.valid?
        expect(subject.errors[:password]).to include("must be between 10 and 16 characters")
      end
    end
  end
end
